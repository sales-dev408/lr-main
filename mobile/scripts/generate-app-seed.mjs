#!/usr/bin/env node
// Generates assets/app-snapshot.json — the offline seed bundled inside the app.
// Run before each app-store release:  node scripts/generate-app-seed.mjs
// Runtime content updates do NOT need this — the app refreshes its AsyncStorage
// snapshot via /api/app/version on launch. The seed only covers a first launch
// with no connectivity.

import { writeFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const API_BASE = process.env.EXPO_PUBLIC_API_URL ?? 'https://okbolfpndeakmchpznmt.supabase.co/functions/v1/router/api';
const OUT = join(dirname(fileURLToPath(import.meta.url)), '..', 'assets', 'app-snapshot.json');
const MAX_INLINE_MEDIA = 200 * 1024; // drop inline data: URLs heavier than 200KB

function stripHeavyMedia(value) {
  if (Array.isArray(value)) return value.map(stripHeavyMedia);
  if (value && typeof value === 'object') {
    const out = {};
    for (const [k, v] of Object.entries(value)) out[k] = stripHeavyMedia(v);
    return out;
  }
  if (typeof value === 'string' && value.startsWith('data:') && value.length > MAX_INLINE_MEDIA) return null;
  return value;
}

const DEFAULT_DISCOUNT_TERMS = 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week';

// Remove values the runtime normalizer would reconstruct anyway. This keeps
// the bundled first-launch seed small without changing the normalized AppState.
function compactVendor(input) {
  const vendor = { ...input };
  delete vendor.location; // unused by normalizeVendor
  for (const key of [
    'address',
    'city',
    'category',
    'latitude',
    'longitude',
    'posSystem',
    'iconUrl',
    'logoUrl',
    'phone',
    'website',
    'discountCode',
    'discountDescription',
    'startsAt',
    'endsAt',
    'walletUrl',
    'vendorType',
    'station',
  ]) {
    if (vendor[key] == null) delete vendor[key];
  }
  if (vendor.membersOnly === false) delete vendor.membersOnly;
  if (vendor.boosted === false) delete vendor.boosted;
  if (vendor.discountTerms === DEFAULT_DISCOUNT_TERMS) delete vendor.discountTerms;
  // PassCreator card ids are not read anywhere in the mobile UI; omitting them
  // keeps hundreds of UUIDs out of the fallback snapshot.
  delete vendor.cardId;
  if (typeof vendor.cuisine === 'string' && vendor.cuisine === vendor.category?.toLowerCase()) delete vendor.cuisine;
  const outerDiscountDescription = vendor.discountDescription ?? null;
  if (vendor.discountDescription === `${vendor.name} member discount`) delete vendor.discountDescription;
  if (vendor.discount != null) {
    if (typeof vendor.discount !== 'object') {
      delete vendor.discount;
    } else {
      vendor.discount = { ...vendor.discount };
      const uniformZeroPercent =
        vendor.discount.type === 'percent' &&
        (vendor.discount.value == null || vendor.discount.value === 0) &&
        vendor.discount.label === '0% Off' &&
        (vendor.discount.description ?? null) === outerDiscountDescription &&
        (vendor.discount.discountCode ?? null) === (vendor.discountCode ?? null) &&
        (vendor.discount.startsAt ?? null) === (vendor.startsAt ?? null) &&
        (vendor.discount.endsAt ?? null) === (vendor.endsAt ?? null) &&
        Boolean(vendor.discount.boosted) === Boolean(vendor.boosted);
      if (uniformZeroPercent) {
        // normalizeVendor expands this compact sentinel back into the same
        // object, including the generated member-discount description.
        vendor.discount = 1;
      } else {
        if (vendor.discount.type === 'fixed') delete vendor.discount.type;
        if (vendor.discount.value === 0) delete vendor.discount.value;
        if (vendor.discount.label === '') delete vendor.discount.label;
        if (vendor.discount.description == null) delete vendor.discount.description;
        if (Object.keys(vendor.discount).length === 0) delete vendor.discount;
      }
    }
  }
  return vendor;
}

function compactApartment(input) {
  const apartment = { ...input };
  delete apartment.createdAt;
  delete apartment.updatedAt;
  for (const key of ['section', 'station', 'address', 'city', 'state', 'zip', 'phone', 'website', 'latitude', 'longitude', 'distanceMiles']) {
    if (apartment[key] == null) delete apartment[key];
  }
  if (apartment.nearRail === false) delete apartment.nearRail;
  if (apartment.listingType === 'apartment') delete apartment.listingType;
  return apartment;
}

function compactSeed(seed) {
  if (Array.isArray(seed.vendors)) {
    seed.vendors = seed.vendors.map(compactVendor);
    const cityByStop = new Map(
      Array.isArray(seed.stops) ? seed.stops.map((stop) => [stop?.name, stop?.city]) : [],
    );
    for (const vendor of seed.vendors) {
      if (vendor.city != null && vendor.city === cityByStop.get(vendor.station)) delete vendor.city;
    }
  }
  if (Array.isArray(seed.apartments)) seed.apartments = seed.apartments.map(compactApartment);
  return seed;
}

const res = await fetch(`${API_BASE}/app`, { cache: 'no-store' });
if (!res.ok) throw new Error(`GET /app failed: ${res.status}`);
const raw = await res.json();
const seed = compactSeed(stripHeavyMedia(raw));
seed.version = 0;
writeFileSync(OUT, JSON.stringify(seed));
console.log(`wrote ${OUT} (${(JSON.stringify(seed).length / 1024).toFixed(0)} KB)`);
