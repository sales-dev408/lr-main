#!/usr/bin/env node
// Audits approved vendor placement and writes/apply a conservative alignment
// migration. Usage:
//   node scripts/audit_vendor_alignment.mjs              # report + migration SQL
//   node scripts/audit_vendor_alignment.mjs --apply      # apply in a transaction
// DATABASE_URL is read from the environment or backend/.env.

import fs from 'node:fs';
import path from 'node:path';
import pg from 'pg';
import { canonicalVendorType, canonicalCuisine } from './vendor_taxonomy.mjs';

function loadBackendEnv() {
  const envPath = path.resolve('backend/.env');
  if (!fs.existsSync(envPath)) return;
  for (const line of fs.readFileSync(envPath, 'utf8').split(/\r?\n/)) {
    const match = line.match(/^([A-Z0-9_]+)=(.*)$/);
    if (!match) continue;
    let value = match[2].trim();
    if ((value.startsWith('"') && value.endsWith('"')) || (value.startsWith("'") && value.endsWith("'"))) value = value.slice(1, -1);
    if (!process.env[match[1]]) process.env[match[1]] = value;
  }
}

loadBackendEnv();
if (!process.env.DATABASE_URL) {
  console.error('DATABASE_URL is required');
  process.exit(1);
}

const APPLY = process.argv.includes('--apply');
const REPORT_PATH = path.resolve('scripts/out/vendor-alignment-report.json');
const SQL_PATH = path.resolve('backend/src/db/migrations/041_vendor_alignment.sql');

const sqlString = (value) => (value == null ? 'NULL' : `'${String(value).replace(/'/g, "''")}'`);

const MANUAL_CUISINE_PREFIXES = [
  [/^adams table\b/i, 'american'],
  [/^aroma india\b/i, 'indian'],
  [/^casa de julia\b/i, 'mexican'],
  [/^moira sushi\b/i, 'sushi'],
  [/^morning squeeze\b/i, 'breakfast'],
  [/^nook kitchen\b/i, 'american'],
  [/^the vig\b/i, 'american'],
];

function manualCuisine(name) {
  for (const [pattern, cuisine] of MANUAL_CUISINE_PREFIXES) {
    if (pattern.test(String(name ?? ''))) return cuisine;
  }
  return null;
}

function summarize(rows, keyFn) {
  const counts = new Map();
  for (const row of rows) {
    const key = keyFn(row);
    counts.set(key, (counts.get(key) ?? 0) + 1);
  }
  return Object.fromEntries([...counts.entries()].sort((a, b) => b[1] - a[1]));
}

async function main() {
  fs.mkdirSync(path.dirname(REPORT_PATH), { recursive: true });
  const client = new pg.Client({ connectionString: process.env.DATABASE_URL, ssl: { rejectUnauthorized: false } });
  await client.connect();
  try {
    const vendors = (await client.query(
      `SELECT id, name, category, vendor_type, cuisine, station, city, address
       FROM vendors WHERE status = 'approved' ORDER BY name, station`,
    )).rows;

    const evaluated = vendors.map((vendor) => {
      const suggested = canonicalVendorType(vendor);
      const inferredCuisine = canonicalCuisine(suggested.vendorType, vendor.category, vendor.cuisine);
      return {
        vendor,
        suggestedType: suggested.vendorType,
        suggestedCuisine: suggested.vendorType === 'restaurant' ? (manualCuisine(vendor.name) ?? inferredCuisine) : inferredCuisine,
        source: suggested.source,
        reason: suggested.reason,
      };
    });

    // Duplicate station rows often come from different source feeds: one row
    // may carry a useful cuisine while the matching rows only say "Bar" or
    // "Restaurant". Canonicalize cuisine within same-name/same-city groups so
    // filtering does not depend on which duplicate station row is displayed.
    const cuisinePriority = (cuisine) => {
      if (!cuisine) return 0;
      if (cuisine === 'american' || cuisine === 'asian') return 1;
      if (['healthy', 'breakfast', 'brunch', 'deli', 'salad', 'dessert', 'ice cream', 'bakery'].includes(cuisine)) return 2;
      return 3;
    };
    const groups = new Map();
    for (const item of evaluated) {
      const key = `${item.vendor.name.toLowerCase().replace(/[^a-z0-9]/g, '')}|${String(item.vendor.city ?? '').toLowerCase()}`;
      if (!groups.has(key)) groups.set(key, []);
      groups.get(key).push(item);
    }
    for (const items of groups.values()) {
      const restaurantItems = items.filter((item) => item.suggestedType === 'restaurant');
      if (restaurantItems.length < 2) continue;
      const candidates = new Map();
      for (const item of restaurantItems) {
        if (!item.suggestedCuisine) continue;
        candidates.set(item.suggestedCuisine, (candidates.get(item.suggestedCuisine) ?? 0) + 1);
      }
      if (!candidates.size) continue;
      const chosen = [...candidates.entries()].sort((a, b) => {
        const priorityDelta = cuisinePriority(b[0]) - cuisinePriority(a[0]);
        if (priorityDelta) return priorityDelta;
        return b[1] - a[1];
      })[0][0];
      for (const item of restaurantItems) item.suggestedCuisine = chosen;
    }

    const fixes = [];
    const review = [];
    for (const item of evaluated) {
      const { vendor, suggestedType, suggestedCuisine, source, reason } = item;
      const typeChanged = suggestedType !== vendor.vendor_type;
      const cuisineChanged = (suggestedCuisine ?? null) !== (vendor.cuisine ?? null);
      if (typeChanged || cuisineChanged) {
        fixes.push({
          id: vendor.id,
          name: vendor.name,
          city: vendor.city,
          station: vendor.station,
          category: vendor.category,
          currentType: vendor.vendor_type,
          suggestedType,
          currentCuisine: vendor.cuisine,
          suggestedCuisine,
          source,
          reason,
          typeChanged,
          cuisineChanged,
        });
      }
      if (/^(locally-owned|quick service$|foods$|dining$|restaurant$)/i.test(String(vendor.category ?? '').trim())) {
        review.push({
          id: vendor.id,
          name: vendor.name,
          category: vendor.category,
          vendorType: vendor.vendor_type,
          suggestedType,
          station: vendor.station,
        });
      }
    }

    const report = {
      generatedAt: new Date().toISOString(),
      approvedVendors: vendors.length,
      rowsNeedingAnyUpdate: fixes.length,
      vendorTypeChanges: fixes.filter((f) => f.typeChanged).length,
      cuisineChanges: fixes.filter((f) => f.cuisineChanged).length,
      transitions: summarize(fixes.filter((f) => f.typeChanged), (f) => `${f.currentType} -> ${f.suggestedType}`),
      reasons: summarize(fixes.filter((f) => f.typeChanged), (f) => f.reason),
      genericCategoryReviewCount: review.length,
      fixes,
      genericCategoryReview: review,
    };
    fs.writeFileSync(REPORT_PATH, `${JSON.stringify(report, null, 2)}\n`);

    const values = fixes.map((f) => `  (${sqlString(f.id)}::uuid, ${sqlString(f.suggestedType)}, ${sqlString(f.suggestedCuisine)}, ${sqlString(f.reason)})`).join(',\n');
    const migration = `-- v1.0.6 business-directory alignment audit, generated ${report.generatedAt}
-- Conservative placement corrections for approved vendors. A backup of every
-- affected pre-update row is retained in _backup_vendors_alignment_041.
CREATE TABLE IF NOT EXISTS _backup_vendors_alignment_041 AS SELECT * FROM vendors WHERE false;

CREATE TEMP TABLE vendor_alignment_fixes (
  id uuid PRIMARY KEY,
  vendor_type text NOT NULL,
  cuisine text NULL,
  reason text NOT NULL
) ON COMMIT DROP;

INSERT INTO vendor_alignment_fixes (id, vendor_type, cuisine, reason) VALUES
${values || '  (NULL::uuid, \'other\', NULL, \'no-op\')'};

INSERT INTO _backup_vendors_alignment_041
SELECT v.* FROM vendors v
JOIN vendor_alignment_fixes f ON f.id = v.id
WHERE NOT EXISTS (SELECT 1 FROM _backup_vendors_alignment_041 b WHERE b.id = v.id);

UPDATE vendors v
SET vendor_type = f.vendor_type,
    cuisine = f.cuisine,
    updated_at = now()
FROM vendor_alignment_fixes f
WHERE f.id = v.id
  AND v.status = 'approved';
`;
    fs.mkdirSync(path.dirname(SQL_PATH), { recursive: true });
    fs.writeFileSync(SQL_PATH, migration);

    console.log(`approved vendors: ${vendors.length}`);
    console.log(`rows needing updates: ${fixes.length}`);
    console.log(`vendor_type changes: ${report.vendorTypeChanges}`);
    console.log(`cuisine changes: ${report.cuisineChanges}`);
    console.log('transitions:', report.transitions);
    console.log(`report: ${REPORT_PATH}`);
    console.log(`migration: ${SQL_PATH}`);

    if (APPLY && fixes.length > 0) {
      console.log('applying migration in a transaction...');
      await client.query('BEGIN');
      await client.query(migration);
      await client.query('COMMIT');
      console.log('applied');
    }
  } catch (error) {
    if (APPLY) {
      try { await client.query('ROLLBACK'); } catch {}
    }
    throw error;
  } finally {
    await client.end();
  }
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
