// Normalize vendors.category: dedupe repeated "/" segments, unify case for
// well-known labels, normalize separators. Dry-run prints the diff; run with
// APPLY=1 to write.
import dotenv from 'dotenv';
import pg from 'pg';
import fs from 'fs';

dotenv.config({ path: '.env' });
const pool = new pg.Pool({ connectionString: process.env.DATABASE_URL, ssl: { rejectUnauthorized: false } });
const APPLY = process.env.APPLY === '1';

// Canonical casing for segments seen in the wild (lowercase key -> label).
const CASE_MAP = new Map(Object.entries({
  'american': 'American', 'asian': 'Asian', 'bbq': 'BBQ', 'bar': 'Bar',
  'barber': 'Barber', 'bars & breweries': 'Bars & Breweries', 'beer': 'Beer',
  'breakfast': 'Breakfast', 'brunch': 'Brunch', 'burgers': 'Burgers',
  'cafe': 'Cafe', 'café': 'Café', 'chicken': 'Chicken', 'chinese': 'Chinese',
  'cocktail bar': 'Cocktail Bar', 'coffee': 'Coffee', 'dessert': 'Dessert',
  'desserts': 'Desserts', 'dining': 'Dining', 'fast food': 'Fast Food',
  'grocery': 'Grocery', 'hotel': 'Hotel', 'italian': 'Italian',
  'japanese': 'Japanese', 'jewelry': 'Jewelry', 'mexican': 'Mexican',
  'museum': 'Museum', 'nails': 'Nails', 'nightlife': 'Nightlife',
  'pizza': 'Pizza', 'pub': 'Pub', 'restaurant': 'Restaurant',
  'sandwiches': 'Sandwiches', 'seafood': 'Seafood', 'shopping': 'Shopping',
  'shopping mall': 'Shopping mall', 'southern': 'Southern', 'soul food': 'Soul Food',
  'sports bar': 'Sports Bar', 'steakhouse': 'Steakhouse', 'sushi': 'Sushi',
  'thai': 'Thai', 'university': 'University', 'venue': 'Venue',
}));

// Capitalize the first letter of a segment only — keeps interior casing like
// "Men's", "Décor", "dim sum" intact.
const capFirst = (s) => (s[0] ? s[0].toUpperCase() + s.slice(1) : s);

function normalize(cat) {
  const out = cat.replace(/\s*\/\s*/g, ' / ').replace(/\s+/g, ' ').trim();
  const segs = out.split(' / ').map((s) => s.trim()).filter(Boolean);
  const seen = new Set();
  const deduped = [];
  for (const seg of segs) {
    const key = seg.toLowerCase();
    if (seen.has(key)) continue;
    seen.add(key);
    deduped.push(CASE_MAP.get(key) ?? capFirst(seg));
  }
  return deduped.join(' / ');
}

const { rows } = await pool.query(`SELECT DISTINCT category FROM vendors WHERE status='approved' AND category IS NOT NULL`);
const map = new Map();
for (const { category } of rows) {
  const n = normalize(category);
  if (n !== category) map.set(category, n);
}
console.log(`${map.size} distinct category values would change:`);
const changes = [...map.entries()].sort();
for (const [from, to] of changes) console.log(`  ${JSON.stringify(from)}  ->  ${JSON.stringify(to)}`);
fs.writeFileSync('scripts/category-map.json', JSON.stringify(changes));

if (APPLY) {
  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    await client.query('CREATE TABLE IF NOT EXISTS _backup_vendors_category_cleanup AS SELECT id, category FROM vendors WHERE false');
    await client.query('DROP TABLE IF EXISTS _backup_vendors_category_cleanup');
    await client.query('CREATE TABLE _backup_vendors_category_cleanup AS SELECT id, category FROM vendors');
    for (const [from, to] of changes) {
      const r = await client.query('UPDATE vendors SET category = $2, updated_at = now() WHERE category = $1', [from, to]);
      if (r.rowCount) console.log(`updated ${r.rowCount} rows: ${JSON.stringify(from)} -> ${JSON.stringify(to)}`);
    }
    await client.query('COMMIT');
    console.log('APPLIED');
  } catch (e) {
    await client.query('ROLLBACK');
    throw e;
  } finally {
    client.release();
  }
}
await pool.end();
