// Generic DB query runner for inspection. Usage:
//   node scripts/db-query.mjs <file.sql|inline sql>   (from backend/)
// Or:  node scripts/db-query.mjs "select 1"
import dotenv from 'dotenv';
import pg from 'pg';
import fs from 'fs';

dotenv.config({ path: '.env' });
const pool = new pg.Pool({
  connectionString: process.env.DATABASE_URL,
  ssl: { rejectUnauthorized: false },
});

const sqlArg = process.argv[2];
const sql = fs.existsSync(sqlArg) ? fs.readFileSync(sqlArg, 'utf8') : sqlArg;
const start = Date.now();
try {
  const res = await pool.query(sql);
  const rows = res.rows ?? [];
  console.log(`${rows.length} row(s) in ${Date.now() - start}ms`);
  if (rows.length) console.table(rows);
} catch (e) {
  console.log('ERR', e.message);
  process.exitCode = 1;
} finally {
  await pool.end();
}
