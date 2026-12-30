import dotenv from 'dotenv';
import pg from 'pg';
import fs from 'fs';

dotenv.config({ path: '.env' });
const pool = new pg.Pool({ connectionString: process.env.DATABASE_URL, ssl: { rejectUnauthorized: false } });

const cm = JSON.parse(fs.readFileSync('../scripts/out/contact_merged.json', 'utf8'));
const ALLOW = new Map();
for (const m of cm) {
  const u = m.website || '';
  if (/changinghands\.com\/first-draft-book-bar/.test(u)) ALLOW.set(m.id, u);
  else if (/^http:\/\/gndphx\.com/.test(u)) ALLOW.set(m.id, u);
  else if (/hotelpalomar-phoenix\.com/.test(u) && /blue hound/i.test(m.name)) ALLOW.set(m.id, u);
  else if (/crescentphx\.com/.test(u) && /cocina 10/i.test(m.name)) ALLOW.set(m.id, u);
  else if (/marriott\.com.*westin-phoenix/.test(u)) ALLOW.set(m.id, u);
  else if (/^http:\/\/www\.lds\.org/.test(u)) ALLOW.set(m.id, u);
  else if (/bk\.com\/store-locator/.test(u)) ALLOW.set(m.id, 'https://www.bk.com');
  else if (/locations\.becn\.com/.test(u)) ALLOW.set(m.id, u);
  else if (/pholeoco\.com/.test(u)) ALLOW.set(m.id, u);
}
let n = 0;
for (const [id, url] of ALLOW) {
  const r = await pool.query('UPDATE vendors SET website=$1, updated_at=now() WHERE id=$2 AND website IS NULL RETURNING id', [url, id]);
  n += r.rowCount;
}
console.log('applied curated:', n);
const c = await pool.query("SELECT count(*) FILTER (WHERE website IS NULL OR website='')::int AS no_web, count(*) FILTER (WHERE phone IS NULL OR phone='')::int AS no_phone, count(*)::int AS total FROM vendors");
console.log(c.rows[0]);
await pool.end();
