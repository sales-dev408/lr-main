// Local preview server for clip-worker — a wrangler-dev stand-in for machines
// where Application Control blocks the workerd binary. Serves public/ assets
// first (like the assets binding), then falls through to the Worker fetch
// handler with the vars from wrangler.local.jsonc.
//
//   node dev-server.mjs [port]

import { createServer } from 'node:http';
import { readFile } from 'node:fs/promises';
import { existsSync } from 'node:fs';
import { extname, join, normalize } from 'node:path';
import { fileURLToPath } from 'node:url';
import worker from './dist/worker.mjs';

const root = fileURLToPath(new URL('.', import.meta.url));
const port = Number(process.argv[2]) || 8787;

// Minimal jsonc parse (wrangler configs allow comments/trailing commas).
function parseJsonc(text) {
  return JSON.parse(
    text
      .replace(/\/\*[\s\S]*?\*\//g, '')
      .replace(/(^|\s)\/\/.*$/gm, '$1')
      .replace(/,(\s*[}\]])/g, '$1'),
  );
}
const env = parseJsonc(await readFile(join(root, 'wrangler.local.jsonc'), 'utf8')).vars ?? {};

// Worker code calls caches.default — provide a small in-memory Cache that
// honors the max-age in the stored response's Cache-Control header.
class MemoryCache {
  store = new Map();
  async match(request) {
    const hit = this.store.get(typeof request === 'string' ? request : request.url);
    if (!hit) return undefined;
    if (hit.expires <= Date.now()) {
      this.store.delete(typeof request === 'string' ? request : request.url);
      return undefined;
    }
    return new Response(hit.body, { headers: hit.headers });
  }
  async put(request, response) {
    const ttl = /max-age=(\d+)/.exec(response.headers.get('Cache-Control') ?? '');
    this.store.set(typeof request === 'string' ? request : request.url, {
      body: await response.clone().text(),
      headers: Object.fromEntries(response.headers.entries()),
      expires: Date.now() + (ttl ? Number(ttl[1]) : 60) * 1000,
    });
  }
  async delete(request) {
    return this.store.delete(typeof request === 'string' ? request : request.url);
  }
}
if (!globalThis.caches) globalThis.caches = { default: new MemoryCache() };

// Preview helper: NBA_PREVIEW=1 injects mode:'nba-allstar' into the live
// /settings/theme response, so the All-Star palette + section can be checked
// locally without flipping the published production theme.
if (process.env.NBA_PREVIEW === '1') {
  const realFetch = globalThis.fetch;
  globalThis.fetch = async (input, init) => {
    const res = await realFetch(input, init);
    const url = typeof input === 'string' ? input : input.url;
    if (!url?.includes('/settings/theme')) return res;
    return new Response(JSON.stringify({ ...(await res.json()), mode: 'nba-allstar' }), {
      status: res.status,
      headers: res.headers,
    });
  };
  console.log('NBA_PREVIEW=1 — theme mode forced to nba-allstar');
}

const MIME = { '.jpg': 'image/jpeg', '.jpeg': 'image/jpeg', '.png': 'image/png', '.svg': 'image/svg+xml', '.webp': 'image/webp', '.ico': 'image/x-icon' };

const ctx = { waitUntil: (p) => void p?.catch?.(() => {}), passThroughOnException: () => {} };

createServer(async (req, res) => {
  const url = new URL(req.url, `http://${req.headers.host ?? 'localhost'}`);
  try {
    // Static assets win first, matching the assets binding's default behavior.
    const file = normalize(join(root, 'public', decodeURIComponent(url.pathname)));
    if (!url.pathname.includes('..') && existsSync(file) && extname(file) in MIME) {
      res.writeHead(200, { 'Content-Type': MIME[extname(file)], 'Cache-Control': 'public, max-age=300' });
      res.end(await readFile(file));
      return;
    }
    const response = await worker.fetch(new Request(url, { method: req.method, headers: req.headers }), env, ctx);
    res.writeHead(response.status, Object.fromEntries(response.headers.entries()));
    res.end(Buffer.from(await response.arrayBuffer()));
  } catch (err) {
    console.error('[lrclip preview] request failed', err);
    res.writeHead(500, { 'Content-Type': 'text/plain' });
    res.end('Internal preview server error');
  }
}).listen(port, () => console.log(`lrclip preview → http://localhost:${port}`));
