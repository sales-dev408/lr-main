import dotenv from 'dotenv';
import pg from 'pg';
import fs from 'fs';

dotenv.config({ path: '.env' });
const pool = new pg.Pool({ connectionString: process.env.DATABASE_URL, ssl: { rejectUnauthorized: false } });

const cm = JSON.parse(fs.readFileSync('../scripts/out/contact_merged.json', 'utf8'));
const ids = cm.map((x) => x.id);
const q = await pool.query('SELECT id,name,website,phone FROM vendors WHERE id = ANY($1::uuid[])', [ids]);
const byId = new Map(q.rows.map((r) => [r.id, r]));

let applyW = 0, applyP = 0, both = 0;
const weird = [], appliedWebSamples = [], appliedPhoneSamples = [];
const AGG = /chrone\.work|wixsite|weebly|blogspot|wordpress\.com|tripadvisor|yelp|facebook|instagram|yellowpages|mapquest|foursquare|bbb\.org|linktr|linktree|squarespace|\.godaddysites|\.site\b|\.online\b|\.page\b|doodlekit|simplesite|smugmug|biz\.ly|e-monsite|jimdofree|strikingly|webnode/i;
const goodWeb = [], goodPhone = [];
for (const m of cm) {
  const r = byId.get(m.id);
  if (!r) continue;
  const wOk = m.website && !r.website;
  const pOk = m.phone && !r.phone;
  if (wOk) { applyW++; appliedWebSamples.push([m.name, m.website]); }
  if (pOk) { applyP++; appliedPhoneSamples.push([m.name, m.phone]); }
  if (wOk && pOk) both++;
  if (wOk && AGG.test(m.website)) weird.push([m.name, m.website]);
  if (wOk && !AGG.test(m.website)) goodWeb.push([m.id, m.website]);
  if (pOk) goodPhone.push([m.id, m.phone]);
}
console.log({ applyW, applyP, both, weirdCount: weird.length, goodWeb: goodWeb.length, goodPhone: goodPhone.length });
fs.writeFileSync('../scripts/out/diff_websites.json', JSON.stringify(goodWeb));
fs.writeFileSync('../scripts/out/diff_phones.json', JSON.stringify(goodPhone));
console.table(weird.slice(0, 40));
console.log('--- good web samples ---');
console.table(appliedWebSamples.filter(([, u]) => !AGG.test(u)).slice(0, 25));
await pool.end();
