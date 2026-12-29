import { dbQuery, restQuery, withDbClient, type PoolClient } from './db.ts';
import { generateDiscountCode, humanDiscountLabel, type DiscountType } from './codes.ts';
import { uploadImageDataUrl } from './storage.ts';
import { config } from './config.ts';
import { sendVendorWelcomeEmail } from './resend.ts';
import { qrCodeUrl } from './quickchart.ts';
// Automatic push notifications disabled - only admin can manually trigger push notifications

// Geocoding function using Mapbox Geocoding API
async function geocodeAddress(address: string): Promise<{ latitude: number; longitude: number } | null> {
  if (!config.mapboxAccessToken || !address.trim()) return null;
  
  try {
    const encodedAddress = encodeURIComponent(address);
    const url = `https://api.mapbox.com/geocoding/v5/mapbox.places/${encodedAddress}.json?access_token=${config.mapboxAccessToken}&limit=1`;
    
    const response = await fetch(url);
    if (!response.ok) return null;
    
    const data = await response.json() as { features?: Array<{ center: [number, number] }> };
    if (data.features && data.features.length > 0 && data.features[0]) {
      const [longitude, latitude] = data.features[0].center;
      return { latitude, longitude };
    }
    
    return null;
  } catch (error) {
    console.warn('[vendors] Geocoding error:', error);
    return null;
  }
}

export type VendorCategory = string;

// Maps a free-text vendor category ("Mexican", "Sports Bar", "Coffee", ...) to
// the canonical vendor_type values used by the app's Browse type filters.
export function inferVendorType(category: string | null | undefined): string | null {
  if (!category) return null;
  const raw = category.trim();
  if (!raw) return null;
  const lower = raw.toLowerCase();
  const first = lower.split('/')[0]?.trim() ?? lower;
  if (lower === 'restaurant' || lower === 'bar' || lower === 'cafe' || lower === 'other' || lower === 'beauty' || lower === 'boutique') return lower;
  if (lower === 'services') return 'other';
  if (/^pharmacy(\/|$)/i.test(lower)) return 'beauty';
  if (/(grocery|supermarket|convenience|food & drug|whole foods|farmers'? market|marketplace|liquor\/convenience)/i.test(lower)) return 'other';
  if (/(beauty|barber|salon|nail|lash|brow\b|spa\b|hair|tattoo|piercing|wellness|fitness|gym\b|yoga|pilates|massage|chiropract|dental|optical|eyecare|vision care|medical clinic|urgent care|health)/i.test(first)) return 'beauty';
  if (/(caf[eé]|coffee|espresso|tea\b|boba|bagel|juice|smoothie|bakery|doughnut|donut|dessert|ice cream)/i.test(first)) return 'cafe';
  if (/^(bar\b|pub\b|brewery|brewpub|cidery|cocktail|sports bar|wine bar|rooftop bar|beer|irish pub|gastropub|speakeasy|nightclub|hookah)/i.test(first)) return 'bar';
  if (/(restaurant|dining|small plates|grill|pizza|mexican|taco|burger|bbq|breakfast|brunch|diner|sandwich|sushi|ramen|pho\b|thai|italian|chinese|japanese|korean|indian|mediterranean|seafood|steak|wing|deli|eatery|kitchen|bistro|poke|vegan|southern|vietnamese|filipino|hawaiian|latin|american|british|cuban|chicken|fast[- ]casual|fast food|quick service)/i.test(lower) || first === 'asian') return 'restaurant';
  if (!/(arcade|entertainment|theater|recreation|repair|alterations|printshop|letterpress|framing)/i.test(lower) && /(boutique|apparel|clothing|jewelry|eyewear|gift|books\b|bookstore|florist|flowers?\b|home d[eé]cor|antiques?|vintage|thrift|shoes?\b|fashion|accessories|sporting goods|records?|comics?|collectibles|toys?\b|pet supplies|crafts|specialty retail|^shopping$|^specialty$|used books|sports apparel)/i.test(lower)) return 'boutique';
  if (/(convenience|market|store|retail|shop|sport|entertainment|music|service|venue|museum|office|civic|school|university|theater|arcade|bowling)/i.test(lower)) return 'other';
  return 'restaurant';
}

// Cuisine is only meaningful for restaurants; generic labels like "Dining" or
// "Restaurant" carry no cuisine information.
export function inferCuisine(category: string | null | undefined, vendorType: string | null): string | null {
  if (!category || vendorType !== 'restaurant') return null;
  const raw = category.trim();
  if (!raw || /^(restaurant|dining|food)$/i.test(raw)) return null;
  return raw.toLowerCase();
}

export interface CreateVendorInput {
  name: string;
  ownerName?: string | null;
  address?: string | null;
  city?: string | null;
  station?: string | null;
  category: VendorCategory;
  email?: string | null;
  phone?: string | null;
  website?: string | null;
  discountType: DiscountType;
  discountValue: number;
  discountDescription?: string | null;
  discountTerms?: string | null;
  discountStartsAt?: string | null;
  discountEndsAt?: string | null;
  boosted?: boolean;
  membersOnly?: boolean;
  latitude?: number | null;
  longitude?: number | null;
  iconDataUrl?: string | null;
  logoDataUrl?: string | null;
}

export interface CreateVendorResult {
  vendor: { id: string; name: string; ownerName: string | null; address: string | null; category: string; email: string | null; phone: string | null };
  discountCode: string;
  discount: { id: string; type: DiscountType; value: number; label: string };
}

// "Add a vendor" workflow: creates the vendor and its exclusive discount,
// which hangs off the vendor directly (the membership card system is gone).
// Anyone with the app can redeem the deal via the anonymous QR flow.
export async function createVendorWithDiscount(input: CreateVendorInput): Promise<CreateVendorResult> {
  const label = humanDiscountLabel(input.discountType, input.discountValue);

  return await withDbClient(async (client: PoolClient) => {
    await client.query('BEGIN');
    try {
      const defaultTerms = 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week';
      const discountDescription = input.discountDescription?.trim() || (input.discountType === 'bogo' ? 'Buy one, get one offer' : `${label} member discount`);
      const discountTerms = input.discountTerms?.trim() || defaultTerms;
      
      // Auto-geocode if address is provided but coordinates are missing
      let latitude = input.latitude;
      let longitude = input.longitude;
      if (input.address && (!latitude || !longitude)) {
        const coords = await geocodeAddress(input.address);
        if (coords) {
          latitude = coords.latitude;
          longitude = coords.longitude;
        }
      }
      
      const vendorType = inferVendorType(input.category);
      const vendorRows = await client.query<{ id: string }>(
        `INSERT INTO vendors (name, owner_name, location, address, city, station, category, vendor_type, cuisine, pos_type, pos_system, email, phone, website, password_hash, status, latitude, longitude, discount_terms)
         VALUES ($1, $2, $3, $4, $14, $5, $6, $12, $13, NULL, NULL, $7, $8, $15, NULL, 'approved', $9, $10, $11) RETURNING id`,
        [input.name, input.ownerName ?? null, input.address ?? null, input.address ?? null, input.station ?? null, input.category, input.email ?? null, input.phone ?? null, latitude ?? null, longitude ?? null, discountTerms, vendorType, inferCuisine(input.category, vendorType), input.city ?? null, input.website ?? null],
      );
      const vendorId = vendorRows.rows[0]!.id;

      let iconUrl: string | null = null;
      let logoUrl: string | null = null;
      try {
        if (input.iconDataUrl) iconUrl = await uploadImageDataUrl(`vendors/${vendorId}/icon.png`, input.iconDataUrl);
        if (input.logoDataUrl) logoUrl = await uploadImageDataUrl(`vendors/${vendorId}/logo.png`, input.logoDataUrl);
      } catch {
        iconUrl = null;
        logoUrl = null;
      }
      if (iconUrl || logoUrl) {
        await client.query('UPDATE vendors SET icon_url = COALESCE($2, icon_url), logo_url = COALESCE($3, logo_url) WHERE id = $1', [vendorId, iconUrl, logoUrl]);
      }

      const discountCode = generateDiscountCode({ merchantId: input.name || vendorId, type: input.discountType, value: input.discountValue });

      const discountRows = await client.query<{ id: string }>(
        `INSERT INTO discounts (vendor_id, type, value, discount_code, description, active, starts_at, ends_at, boosted, members_only)
         VALUES ($1, $2, $3, $4, $5, true, $6, $7, $8, $9)
         ON CONFLICT (vendor_id) DO UPDATE SET type = EXCLUDED.type, value = EXCLUDED.value, discount_code = COALESCE(discounts.discount_code, EXCLUDED.discount_code), description = EXCLUDED.description, active = true, starts_at = EXCLUDED.starts_at, ends_at = EXCLUDED.ends_at, boosted = EXCLUDED.boosted, members_only = EXCLUDED.members_only, updated_at = now()
         RETURNING id`,
        [vendorId, input.discountType, input.discountValue, discountCode, discountDescription, input.discountStartsAt ?? null, input.discountEndsAt ?? null, input.boosted ?? false, input.membersOnly ?? false],
      );
      const discountId = discountRows.rows[0]!.id;

      await client.query(
        `INSERT INTO transactions (actor_type, action, entity_type, entity_id, metadata)
         VALUES ('admin', 'admin.vendor.create', 'vendor', $1, $2::jsonb)`,
        [vendorId, { name: input.name, discountCode }],
      );

      await client.query('COMMIT');

      const result = {
        vendor: { id: vendorId, name: input.name, ownerName: input.ownerName ?? null, address: input.address ?? null, category: input.category, email: input.email ?? null, phone: input.phone ?? null },
        discountCode,
        discount: { id: discountId, type: input.discountType, value: input.discountValue, label },
      };

      if (input.email) {
        try {
          await sendVendorWelcomeEmail({
            to: input.email,
            vendorName: input.name,
            qrCodeUrl: qrCodeUrl(discountCode, 300),
            discountLabel: label,
            setupUrl: config.vendorPortalUrl,
          });
        } catch (err) {
          console.warn('[vendors] Failed to send welcome email:', err);
        }
      }

      // Automatic push notifications disabled - only admin can manually trigger push notifications

      return result;
    } catch (error) {
      await client.query('ROLLBACK');
      throw error;
    }
  });
}

export interface VendorDirectoryItem {
  id: string;
  name: string;
  address: string | null;
  city: string | null;
  location: string | null;
  category: string | null;
  vendorType: string | null;
  cuisine: string | null;
  station: string | null;
  latitude: number | null;
  longitude: number | null;
  posSystem: string | null;
  iconUrl: string | null;
  logoUrl: string | null;
  phone: string | null;
  website: string | null;
  membersOnly: boolean;
  discountTerms: string | null;
  discount: {
    type: 'fixed' | 'percent' | 'bogo';
    value: number;
    label: string;
    discountCode: string | null;
    description: string | null;
    startsAt: string | null;
    endsAt: string | null;
    boosted: boolean;
  };
  discountCode: string | null;
  discountDescription: string | null;
  boosted: boolean;
  startsAt: string | null;
  endsAt: string | null;
  cardId: string;
  walletUrl: null;
}


function nullableString(value: unknown): string | null {
  return typeof value === 'string' && value.length > 0 ? value : null;
}

function nullableNumber(value: unknown): number | null {
  if (value === null || value === undefined || value === '') return null;
  const parsed = typeof value === 'number' ? value : Number(value);
  return Number.isFinite(parsed) ? parsed : null;
}

export async function getVendorDirectory(vendorId?: string): Promise<VendorDirectoryItem[]> {
  // Read via PostgREST: the direct pg connection dies mid-transfer on this
  // multi-KB result set from edge isolates (CONNECTION_CLOSED / 546).
  const vendorParams: Array<[string, string]> = [
    ['select', 'id,name,address,city,location,category,vendor_type,cuisine,station,latitude,longitude,pos_system,icon_url,logo_url,discount_terms,phone,website'],
    ['status', 'eq.approved'],
    ['order', 'name.asc'],
  ];
  if (vendorId) vendorParams.push(['id', `eq.${vendorId}`]);
  const now = new Date().toISOString();
  const [vendors, discounts] = await Promise.all([
    restQuery<Record<string, unknown>>('vendors', vendorParams),
    restQuery<Record<string, unknown>>('discounts', [
      ['select', 'vendor_id,type,value,discount_code,description,starts_at,ends_at,boosted,members_only'],
      ['active', 'eq.true'],
      ['or', `(starts_at.is.null,starts_at.lte.${now})`],
      ['or', `(ends_at.is.null,ends_at.gte.${now})`],
    ]),
  ]);
  const byVendor = new Map<string, Record<string, unknown>>();
  for (const d of discounts) {
    const id = d.vendor_id as string;
    if (!byVendor.has(id)) byVendor.set(id, d);
  }

  // Inner-join merge (mirrors the old SQL JOIN) and sort: boosted first,
  // then station (nulls last), then name.
  const rows: Array<Record<string, unknown>> = vendors
    .flatMap((vendor): Array<Record<string, unknown>> => {
      const discount = byVendor.get(vendor.id as string);
      if (!discount) return [];
      return [{
        ...vendor,
        discount_type: discount.type ?? null,
        discount_value: discount.value ?? null,
        discount_code: discount.discount_code ?? null,
        discount_description: discount.description ?? null,
        starts_at: discount.starts_at ?? null,
        ends_at: discount.ends_at ?? null,
        boosted: discount.boosted ?? false,
        members_only: discount.members_only ?? false,
      }];
    })
    .sort((a, b) => {
      const boost = (a.boosted ? 0 : 1) - (b.boosted ? 0 : 1);
      if (boost !== 0) return boost;
      const station = String(a.station ?? '￿').localeCompare(String(b.station ?? '￿'));
      return station !== 0 ? station : String(a.name).localeCompare(String(b.name));
    });

  return rows.map((row) => {
    const rawType = nullableString(row.discount_type);
    const type: 'fixed' | 'percent' | 'bogo' = rawType === 'percent' || rawType === 'bogo' ? rawType : 'fixed';
    const value = Number(row.discount_value ?? 0);
    const label = humanDiscountLabel(type, value);
    const discountCode = nullableString(row.discount_code);
    const discountDescription = nullableString(row.discount_description);
    const startsAt = nullableString(row.starts_at);
    const endsAt = nullableString(row.ends_at);
    const boosted = row.boosted === true;
    return {
      id: String(row.id ?? ''),
      name: String(row.name ?? ''),
      address: nullableString(row.address) ?? nullableString(row.location),
      city: nullableString(row.city),
      location: nullableString(row.location),
      category: nullableString(row.category),
      vendorType: nullableString(row.vendor_type),
      cuisine: nullableString(row.cuisine),
      station: nullableString(row.station),
      latitude: nullableNumber(row.latitude),
      longitude: nullableNumber(row.longitude),
      posSystem: nullableString(row.pos_system),
      iconUrl: nullableString(row.icon_url),
      logoUrl: nullableString(row.logo_url),
      phone: nullableString(row.phone),
      website: nullableString(row.website),
      membersOnly: row.members_only === true,
      discountTerms: nullableString(row.discount_terms) ?? 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week',
      discount: {
        type,
        value,
        label,
        discountCode,
        description: discountDescription,
        startsAt,
        endsAt,
        boosted,
      },
      discountCode,
      discountDescription,
      boosted,
      startsAt,
      endsAt,
      cardId: '',
      walletUrl: null,
    };
  });
}

export async function getAdminVendorById(id: string): Promise<Record<string, unknown> | null> {
  const rows = await dbQuery<Record<string, unknown>>(
    `SELECT v.id, v.name, v.owner_name, v.location, v.address, v.city, v.station, v.category, v.vendor_type, v.cuisine, v.email, v.phone, v.website, v.status, v.latitude, v.longitude, v.icon_url, v.logo_url, v.discount_terms, v.pos_type, v.pos_system, v.created_at, v.updated_at,
            d.type AS discount_type, d.value AS discount_value, d.discount_code, d.description AS discount_description,
            d.starts_at AS discount_starts_at, d.ends_at AS discount_ends_at, d.boosted AS discount_boosted, d.members_only AS discount_members_only
     FROM vendors v
     LEFT JOIN LATERAL (
       SELECT d.type, d.value, d.discount_code, d.description, d.starts_at, d.ends_at, d.boosted, d.members_only
       FROM discounts d
       WHERE d.vendor_id = v.id
       ORDER BY d.created_at DESC
       LIMIT 1
     ) d ON true
     WHERE v.id = $1
     LIMIT 1`,
    [id],
  );
  return rows[0] ?? null;
}
