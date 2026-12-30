// Read-only inspection of the production DB (used for admin cleanup tasks).
import dotenv from 'dotenv';
import pg from 'pg';

dotenv.config({ path: new URL('../.env', import.meta.url).pathname.replace(/^\/([A-Za-z]:)/, '$1') });

const pool = new pg.Pool({
  connectionString: process.env.DATABASE_URL,
  ssl: process.env.PGSSLMODE === 'require' ? { rejectUnauthorized: false } : undefined,
});

const q = (label, sql, params) =>
  pool
    .query(sql, params)
    .then((r) => {
      console.log(`\n=== ${label} ===`);
      console.table(r.rows);
    })
    .catch((e) => console.log(`\n=== ${label} FAILED: ${e.message}`));

await q('vendor columns', `SELECT column_name, data_type FROM information_schema.columns WHERE table_name='vendors' ORDER BY ordinal_position`);
await q('category counts', `SELECT category, count(*)::int AS n, count(*) FILTER (WHERE status='approved')::int AS approved FROM vendors GROUP BY 1 ORDER BY 2 DESC`);
await q('vendor_type counts', `SELECT vendor_type, count(*)::int AS n FROM vendors GROUP BY 1 ORDER BY 2 DESC`);
await q('cuisine counts', `SELECT cuisine, count(*)::int AS n FROM vendors GROUP BY 1 ORDER BY 2 DESC NULLS LAST`);
await q('status counts', `SELECT status, count(*)::int AS n FROM vendors GROUP BY 1`);
await q('Maricopa-ish', `SELECT id, name, category, vendor_type, cuisine, status FROM vendors WHERE name ~* 'maricopa|county' ORDER BY name`);
await q('sports-categorized vendors', `SELECT id, name, vendor_type, cuisine, city, status FROM vendors WHERE category='Sports' ORDER BY name LIMIT 100`);
await q('events tables', `SELECT table_name FROM information_schema.tables WHERE table_name ~* 'event' ORDER BY 1`);
await q('admin_events columns', `SELECT column_name, data_type FROM information_schema.columns WHERE table_name='admin_events' ORDER BY ordinal_position`);
await q('missing website or phone (approved)', `SELECT id, name, city, category, vendor_type, cuisine, website, phone FROM vendors WHERE status='approved' AND (website IS NULL OR phone IS NULL) ORDER BY name`);
await q('discounts summary', `SELECT count(*)::int AS total, count(*) FILTER (WHERE active)::int AS active FROM discounts`);
await q('vendors without active membership discount', `
  SELECT v.id, v.name, v.category, v.vendor_type, v.status
  FROM vendors v
  WHERE NOT EXISTS (
    SELECT 1 FROM discounts d JOIN cards c ON c.id=d.card_id AND c.is_membership=true
    WHERE d.vendor_id=v.id AND d.active=true)
  ORDER BY v.name LIMIT 50`);
await q('cards', `SELECT id, name, is_membership, status, theme FROM cards ORDER BY created_at`);

await pool.end();
