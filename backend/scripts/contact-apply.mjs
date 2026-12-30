import dotenv from 'dotenv';
import pg from 'pg';
import fs from 'fs';

dotenv.config({ path: '.env' });
const pool = new pg.Pool({ connectionString: process.env.DATABASE_URL, ssl: { rejectUnauthorized: false } });

const cm = JSON.parse(fs.readFileSync('../scripts/out/contact_merged.json', 'utf8'));
const ids = cm.map((x) => x.id);
const q = await pool.query('SELECT id,name,website,phone FROM vendors WHERE id = ANY($1::uuid[])', [ids]);
const byId = new Map(q.rows.map((r) => [r.id, r]));

// Aggregators, socials, ordering platforms, reference sites — not vendor websites.
const JUNK = /chrone\.work|wixsite|weebly|blogspot|wordpress\.com|tripadvisor|yelp|facebook|instagram|tiktok|twitter|youtube|(^|[/.])x\.com|yellowpages|mapquest|foursquare|bbb\.org|linktr|linktree|squarespace|godaddysites|\.site(\/|$)|\.online(\/|$)|\.page(\/|$)|doodlekit|simplesite|smugmug|biz\.ly|e-monsite|jimdofree|strikingly|webnode|wikipedia|orderexperience|toasttab|doordash|grubhub|ubereats|seamless|clover\.com|spoton|chownow|bentobox|beyondmenu|menupix|allmenus|singleplatform|olo\.com|slice(life)?\.com|google\.com|maps\.|apple\.com|amazon\.com|yelpcdn|sec\.edgar|linkedin|reddit|nextdoor|patch\.com|glassdoor|indeed|ziprecruiter|eventbrite|ticketmaster|booking\.com|expedia|hotels\.com|trip\.com|airbnb|vrbo|apartments\.com|zillow|trulia|realtor\.com|rent\.com|yelp\.|opentable|resy\.com|esmtb\.net|waze\.com|parkopedia|spothero|parkwhiz|bestparking/i;

const STOPWORDS = new Set(['the', 'and', 'of', 'a', 'an', 'at', 'in', 'on', 'for', 'bar', 'shop', 'store', 'az', 'arizona', 'phoenix', 'tempe', 'mesa', 'llc', 'inc', 'co', 'company', 'cafe', 'restaurant', 'downtown', 'phx', 'www', 'com', 'net', 'org', 'http', 'https']);

function tokens(s) {
  return (s || '').toLowerCase().replace(/[^a-z0-9 ]/g, ' ').split(/\s+/).filter((t) => t.length >= 4 && !STOPWORDS.has(t));
}

function domain(host) {
  return (host || '').toLowerCase().replace(/^www\./, '').replace(/^en\./, '').split('/')[0];
}

function webOk(vendorName, url) {
  let host;
  try {
    host = new URL(/^https?:/i.test(url) ? url : 'http://' + url).hostname;
  } catch { return { ok: false, reason: 'bad-url' }; }
  if (JUNK.test(url)) return { ok: false, reason: 'junk-domain' };
  const dom = domain(host).replace(/\.(com|net|org|us|co|io|biz|info|shop|store|menu|hair|bar|llc|inc)$/i, '');
  const domTokens = dom.split(/[^a-z0-9]+/).filter((t) => t.length >= 4 && !STOPWORDS.has(t));
  const nameTokens = tokens(vendorName);
  const domNorm = dom.replace(/[^a-z0-9]/g, '');
  // shared token, or vendor-name substring inside domain (handles smooshed domains)
  const shared = nameTokens.some((t) => domTokens.includes(t) || domNorm.includes(t)) ||
    domTokens.some((t) => nameTokens.includes(t));
  if (!shared) return { ok: false, reason: 'no-name-match' };
  return { ok: true };
}

function normPhone(p) {
  if (!p) return null;
  const digits = p.replace(/\D/g, '');
  const d = digits.length === 11 && digits.startsWith('1') ? digits.slice(1) : digits;
  if (d.length !== 10) return null;
  return `(${d.slice(0, 3)}) ${d.slice(3, 6)}-${d.slice(6)}`;
}

let appliedW = 0, appliedP = 0;
const rejected = [], applied = [];

for (const m of cm) {
  const r = byId.get(m.id);
  if (!r) continue;
  if (m.website && !r.website) {
    const verdict = webOk(r.name, m.website);
    if (verdict.ok) {
      let url = m.website.trim();
      if (!/^https?:/i.test(url)) url = 'http://' + url;
      await pool.query('UPDATE vendors SET website=$1, updated_at=now() WHERE id=$2 AND website IS NULL', [url, m.id]);
      appliedW++;
      applied.push([r.name, url]);
    } else {
      rejected.push([r.name, m.website, verdict.reason]);
    }
  }
  if (m.phone && !r.phone) {
    const ph = normPhone(m.phone);
    if (ph) {
      await pool.query('UPDATE vendors SET phone=$1, updated_at=now() WHERE id=$2 AND phone IS NULL', [ph, m.id]);
      appliedP++;
    }
  }
}

console.log({ appliedW, appliedP, rejected: rejected.length });
fs.writeFileSync('../scripts/out/contact_apply_rejected.json', JSON.stringify(rejected, null, 1));
console.log('--- rejected (for review) ---');
rejected.slice(0, 60).forEach((r) => console.log(r[2].padEnd(14), r[0], '→', r[1]));
await pool.end();
