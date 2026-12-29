import { dbQuery, restQuery } from './db.ts';
import { z } from 'npm:zod@4.6.7';

export interface ApartmentRecord {
  id: string;
  name: string;
  listing_type: 'apartment' | 'hotel';
  section: string | null;
  station: string | null;
  address: string | null;
  city: string | null;
  state: string | null;
  zip: string | null;
  phone: string | null;
  website: string | null;
  latitude: number | null;
  longitude: number | null;
  near_rail: boolean;
  distance_miles: number | null;
  created_at: string;
  updated_at: string;
}

export const apartmentSchema = z.object({
  name: z.string().min(1),
  listing_type: z.enum(['apartment', 'hotel']).optional().nullable(),
  section: z.string().optional().nullable(),
  station: z.string().optional().nullable(),
  address: z.string().optional().nullable(),
  city: z.string().optional().nullable(),
  state: z.string().optional().nullable(),
  zip: z.string().optional().nullable(),
  phone: z.string().optional().nullable(),
  website: z.string().optional().nullable(),
  latitude: z.number().optional().nullable(),
  longitude: z.number().optional().nullable(),
});

const COLUMNS = 'id, name, listing_type, section, station, address, city, state, zip, phone, website, latitude, longitude, near_rail, distance_miles, created_at, updated_at';

function haversineMiles(lat1: number, lon1: number, lat2: number, lon2: number): number {
  const toRad = (deg: number) => (deg * Math.PI) / 180;
  const dLat = toRad(lat2 - lat1);
  const dLon = toRad(lon2 - lon1);
  const a =
    Math.sin(dLat / 2) ** 2 +
    Math.cos(toRad(lat1)) * Math.cos(toRad(lat2)) * Math.sin(dLon / 2) ** 2;
  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
  return 3958.8 * c; // Earth radius in miles
}

async function nearestRailStop(latitude: number, longitude: number): Promise<{ station: string | null; distanceMiles: number | null }> {
  const rows = await dbQuery<{ station: string; lat: number; lng: number }>(
    `SELECT name AS station, AVG(latitude) AS lat, AVG(longitude) AS lng
     FROM stops
     WHERE latitude IS NOT NULL AND longitude IS NOT NULL
     GROUP BY name`,
  );
  let nearest: { station: string | null; distanceMiles: number | null } = { station: null, distanceMiles: null };
  let best = Infinity;
  for (const row of rows) {
    const d = haversineMiles(latitude, longitude, row.lat, row.lng);
    if (d < best) {
      best = d;
      nearest = { station: row.station, distanceMiles: d };
    }
  }
  return nearest;
}

function railProximity(station: string | null, distanceMiles: number | null): { nearRail: boolean; station: string | null; distanceMiles: number | null } {
  if (!station || distanceMiles === null) return { nearRail: false, station: null, distanceMiles: null };
  return { nearRail: distanceMiles <= 0.5, station, distanceMiles };
}

export function listApartments(opts: { nearRail?: boolean } = {}): Promise<ApartmentRecord[]> {
  // Read via PostgREST: the direct pg connection dies mid-transfer on
  // multi-KB result sets from edge isolates (CONNECTION_CLOSED / 546).
  const params: Array<[string, string]> = [
    ['select', COLUMNS.replace(/\s/g, '')],
    ['order', 'section.asc.nullslast,name.asc'],
  ];
  if (opts.nearRail) params.push(['near_rail', 'eq.true']);
  return restQuery<ApartmentRecord>('apartments_hotels', params);
}

export async function getApartment(id: string): Promise<ApartmentRecord | null> {
  const rows = await dbQuery<ApartmentRecord>(`SELECT ${COLUMNS} FROM apartments_hotels WHERE id = $1 LIMIT 1`, [id]);
  return rows[0] ?? null;
}

export async function createApartment(input: z.infer<typeof apartmentSchema>): Promise<ApartmentRecord> {
  let station = input.station ?? null;
  let nearRail = false;
  let distanceMiles: number | null = null;
  if (input.latitude != null && input.longitude != null) {
    const nearest = await nearestRailStop(input.latitude, input.longitude);
    if (nearest.station && nearest.distanceMiles !== null) {
      const proximity = railProximity(nearest.station, nearest.distanceMiles);
      station = proximity.station ?? station;
      nearRail = proximity.nearRail;
      distanceMiles = proximity.distanceMiles;
    }
  }
  const rows = await dbQuery<ApartmentRecord>(
    `INSERT INTO apartments_hotels (name, listing_type, section, station, address, city, state, zip, phone, website, latitude, longitude, near_rail, distance_miles)
     VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14)
     RETURNING ${COLUMNS}`,
    [input.name, input.listing_type ?? 'apartment', input.section ?? null, station, input.address ?? null, input.city ?? null, input.state ?? null, input.zip ?? null, input.phone ?? null, input.website ?? null, input.latitude ?? null, input.longitude ?? null, nearRail, distanceMiles],
  );
  return rows[0]!;
}

export async function updateApartment(
  id: string,
  input: Partial<z.infer<typeof apartmentSchema>>,
): Promise<ApartmentRecord | null> {
  const existing = await getApartment(id);
  if (!existing) return null;
  const latitude = input.latitude ?? existing.latitude;
  const longitude = input.longitude ?? existing.longitude;
  let station = input.station ?? existing.station;
  let nearRail = existing.near_rail;
  let distanceMiles = existing.distance_miles;
  const coordinatesChanged =
    (input.latitude != null && input.latitude !== existing.latitude) ||
    (input.longitude != null && input.longitude !== existing.longitude);
  if (latitude != null && longitude != null) {
    const nearest = await nearestRailStop(latitude, longitude);
    // If the stops table has not been geocoded yet, proximity is unknown rather
    // than false. Preserve it for unrelated edits, but do not carry stale rail
    // eligibility across a relocation.
    if (nearest.station && nearest.distanceMiles !== null) {
      const proximity = railProximity(nearest.station, nearest.distanceMiles);
      station = proximity.station ?? station;
      nearRail = proximity.nearRail;
      distanceMiles = proximity.distanceMiles;
    } else if (coordinatesChanged) {
      station = input.station ?? null;
      nearRail = false;
      distanceMiles = null;
    }
  }
  const rows = await dbQuery<ApartmentRecord>(
    `UPDATE apartments_hotels
     SET name = COALESCE($2, name),
         listing_type = COALESCE($3, listing_type),
         section = COALESCE($4, section),
         station = COALESCE($5, station),
         address = COALESCE($6, address),
         city = COALESCE($7, city),
         state = COALESCE($8, state),
         zip = COALESCE($9, zip),
         phone = COALESCE($10, phone),
         website = COALESCE($11, website),
         latitude = COALESCE($12, latitude),
         longitude = COALESCE($13, longitude),
         near_rail = COALESCE($14, near_rail),
         distance_miles = COALESCE($15, distance_miles),
         updated_at = now()
     WHERE id = $1
     RETURNING ${COLUMNS}`,
    [id, input.name ?? null, input.listing_type ?? null, input.section ?? null, station, input.address ?? null, input.city ?? null, input.state ?? null, input.zip ?? null, input.phone ?? null, input.website ?? null, input.latitude ?? null, input.longitude ?? null, nearRail, distanceMiles],
  );
  return rows[0] ?? null;
}

export async function deleteApartment(id: string): Promise<boolean> {
  const rows = await dbQuery<{ id: string }>('DELETE FROM apartments_hotels WHERE id = $1 RETURNING id', [id]);
  return rows.length > 0;
}
