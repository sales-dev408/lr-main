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

await q('all tables', `SELECT table_schema, table_name FROM information_schema.tables WHERE table_schema NOT IN ('pg_catalog','information_schema') ORDER BY 1,2`);
await q('admin_events rows', `SELECT id, title, event_date, event_time, city, event_type, sport FROM admin_events ORDER BY event_date NULLS LAST`);
await q('missing counts', `
  SELECT count(*)::int AS approved_vendors,
         count(*) FILTER (WHERE website IS NULL)::int AS no_website,
         count(*) FILTER (WHERE phone IS NULL)::int AS no_phone,
         count(*) FILTER (WHERE website IS NULL AND phone IS NULL)::int AS neither,
         count(DISTINCT name) FILTER (WHERE website IS NULL OR phone IS NULL)::int AS distinct_names_missing
  FROM vendors WHERE status='approved'`);
await q('distinct names missing website', `
  SELECT name, city, count(*)::int AS rows FROM vendors
  WHERE status='approved' AND website IS NULL
  GROUP BY 1,2 ORDER BY 1 LIMIT 60`);
await q('vendors named like new adds', `SELECT id, name, city, category, vendor_type, cuisine, status FROM vendors WHERE name ~* 'white|coco' ORDER BY name`);
await q('category counts for admin 3', `SELECT category, count(*)::int AS n FROM vendors WHERE category IN ('Sports','Dining','Entertainment') GROUP BY 1`);

await pool.end();
