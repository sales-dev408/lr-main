// Shared search matching for the app's directory screens.
// - Case/diacritic/punctuation-insensitive ("Denū" -> "denu", "&" -> "and")
// - Every word in the query must match somewhere (AND), in any order/field
// - Plain-language synonyms and plural/singular tolerance ("dentists" ->
//   dentist/dental/medical, "ramen" -> japanese)
// - A score ranks name hits first, then address/category/station

export function normalizeSearchText(s: string | null | undefined): string {
  return (s ?? '')
    .normalize('NFKD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()
    .replace(/&/g, ' and ')
    .replace(/['’]/g, '')
    .replace(/[^a-z0-9]+/g, ' ')
    .trim();
}

// Plain-language aliases so everyday words find the categories the directory
// actually stores ("dentist" -> Medical/Dental, "ramen" -> Japanese, etc).
const TOKEN_SYNONYMS: Record<string, string[]> = {
  dentist: ['dentist', 'dental', 'medical'],
  dental: ['dental', 'dentist', 'medical'],
  doctor: ['doctor', 'medical', 'clinic', 'physician', 'health'],
  dr: ['dr', 'doctor', 'medical', 'clinic'],
  hospital: ['hospital', 'medical', 'clinic', 'health'],
  clinic: ['clinic', 'medical', 'health'],
  urgentcare: ['urgentcare', 'urgent', 'clinic', 'medical'],
  ramen: ['ramen', 'japanese'],
  sushi: ['sushi', 'japanese'],
  taco: ['taco', 'mexican'],
  pizza: ['pizza', 'pizzeria', 'italian'],
  burger: ['burger', 'american', 'hamburger'],
  beer: ['beer', 'brewery', 'pub', 'bar'],
  bar: ['bar', 'bars', 'nightlife', 'pub'],
  club: ['club', 'nightclub', 'nightlife'],
  gym: ['gym', 'fitness', 'ymca'],
  yoga: ['yoga', 'fitness', 'wellness'],
  spa: ['spa', 'medspa', 'salon', 'wellness'],
  salon: ['salon', 'hair', 'medspa'],
  barber: ['barber', 'barbershop', 'hair', 'grooming'],
  nails: ['nails', 'nail', 'manicure', 'salon'],
  tattoo: ['tattoo', 'piercing'],
  massage: ['massage', 'spa', 'wellness'],
  hotel: ['hotel', 'resort', 'inn', 'suites', 'lodging'],
  motel: ['motel', 'hotel', 'inn', 'lodging'],
  movie: ['movie', 'theater', 'theatre', 'cinema'],
  theater: ['theater', 'theatre', 'cinema', 'movie'],
  theatre: ['theatre', 'theater', 'cinema', 'movie'],
  kids: ['kids', 'family', 'children'],
  steak: ['steak', 'steakhouse', 'steakhouses'],
  coffee: ['coffee', 'cafe', 'espresso'],
  cafe: ['cafe', 'coffee'],
  pharmacy: ['pharmacy', 'drugstore', 'grocery'],
  drugstore: ['drugstore', 'pharmacy'],
  grocery: ['grocery', 'pharmacy', 'market', 'supermarket'],
  boutique: ['boutique', 'boutiques', 'clothing', 'fashion'],
  jewelry: ['jewelry', 'jewellery', 'jeweler'],
  vet: ['vet', 'veterinary', 'pet'],
  apartment: ['apartment', 'apartments', 'rental', 'rentals', 'condo'],
  condo: ['condo', 'condominium', 'apartment'],
  train: ['train', 'rail', 'station', 'stop', 'metro'],
  rail: ['rail', 'train', 'station', 'stop', 'metro'],
  stadium: ['stadium', 'arena', 'ballpark', 'field'],
  arena: ['arena', 'stadium', 'center'],
  baseball: ['baseball', 'dbacks', 'diamondbacks', 'mlb'],
  basketball: ['basketball', 'suns', 'nba'],
  football: ['football', 'cardinals', 'nfl'],
  museum: ['museum', 'gallery', 'art'],
  gallery: ['gallery', 'art', 'museum'],
  brunch: ['brunch', 'breakfast', 'diner'],
  breakfast: ['breakfast', 'brunch', 'diner'],
  wings: ['wings', 'wing', 'chicken'],
  bbq: ['bbq', 'barbecue', 'barbeque', 'smokehouse'],
};

let synonymLookup: Map<string, string[]> | null = null;
const SYNONYM_LOOKUP = {
  get(token: string): string[] | undefined {
    if (!synonymLookup) {
      synonymLookup = new Map(Object.entries(TOKEN_SYNONYMS));
    }
    return synonymLookup.get(token);
  },
};

function queryTokens(term: string): string[] {
  return normalizeSearchText(term).split(' ').filter(Boolean);
}

// Directory rows are re-scored after every keystroke. Their field values are
// immutable between data reloads, so cache the expensive Unicode/regex
// normalization instead of repeating it thousands of times per keystroke.
const normalizedFieldCache = new Map<string, string>();
const variantCache = new Map<string, string[]>();

function normalizeField(field: string | null | undefined): string {
  const value = field ?? '';
  const cached = normalizedFieldCache.get(value);
  if (cached !== undefined) return cached;
  const normalized = normalizeSearchText(value);
  if (normalizedFieldCache.size > 5000) normalizedFieldCache.clear();
  normalizedFieldCache.set(value, normalized);
  return normalized;
}

// All forms a query token can take: itself, crude plural/singular variants
// ("dentists" -> "dentist"), and any plain-language synonyms.
function tokenVariants(token: string): string[] {
  const cached = variantCache.get(token);
  if (cached) return cached;
  const variants = new Set<string>([token]);
  if (token.endsWith('ies') && token.length > 3) variants.add(`${token.slice(0, -3)}y`);
  if (token.endsWith('es') && token.length > 3) variants.add(token.slice(0, -2));
  if (token.endsWith('s') && token.length > 2) variants.add(token.slice(0, -1));
  if (!token.endsWith('s')) variants.add(`${token}s`);
  for (const alias of SYNONYM_LOOKUP.get(token) ?? []) {
    variants.add(alias);
  }
  const result = [...variants];
  variantCache.set(token, result);
  return result;
}

function fieldMatches(field: string, variant: string): boolean {
  return field.includes(variant);
}

/**
 * Returns a match score (lower is better) or null when the query doesn't
 * match. `fields` should be ordered most-important first.
 */
export function searchScore(fields: (string | null | undefined)[], term: string): number | null {
  const tokens = queryTokens(term);
  if (!tokens.length) return 0;
  const normalized = fields.map((f) => ` ${normalizeField(f)} `);
  let score = 0;
  for (const token of tokens) {
    const variants = tokenVariants(token);
    const idx = normalized.findIndex((f) => variants.some((v) => fieldMatches(f, v)));
    if (idx < 0) return null;
    score += idx;
  }
  // Exact-name bonus so 'Fry's' beats 'Fry's Pharmacy' for a 'frys' query.
  if (normalized[0] && normalized[0].trim() === tokens.join(' ')) score -= 2;
  return score;
}

export function matchesSearch(fields: (string | null | undefined)[], term: string): boolean {
  return searchScore(fields, term) !== null;
}
