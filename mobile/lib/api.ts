import { InteractionManager } from 'react-native';
import { getApiBaseUrl } from './config';
import { ApiError } from './errors';
import { fetchCached } from './cache';
import { EVENT_LINK_FALLBACKS } from './eventLinkFallbacks';
import type {
  Ad,
  AdminAuthProfile,
  ApartmentRecord,
  AppState,
  AuthResponse,
  ContentBlock,
  ContentKind,
  DiscountType,
  ErrorShape,
  RealEstateRecord,
  RssEvent,
  StopRecord,
  ThemeSettings,
  VendorListItem,
} from './types';
import { setStops } from './stops';
import { getItem, setItem } from './storage';

const PUSH_TOKEN_KEY = 'lr.mobile.pushToken';



function toNumber(value: unknown): number {
  const parsed = typeof value === 'number' ? value : Number(value);
  return Number.isFinite(parsed) ? parsed : 0;
}

function toNullableNumber(value: unknown): number | null {
  if (value === null || value === undefined || value === '') {
    return null;
  }
  const parsed = Number(value);
  return Number.isFinite(parsed) ? parsed : null;
}

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === 'object' && value !== null;
}

// Maps a free-text vendor category ("Mexican", "Sports Bar", "Coffee", ...) to
// the canonical vendor_type values used by the Browse type filters.
export function inferVendorType(value: unknown): string | null {
  if (typeof value !== 'string') return null;
  const raw = value.trim();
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






async function parseError(response: Response): Promise<{ code: string; message: string }> {
  try {
    const body = (await response.json()) as ErrorShape;
    if (typeof body.error === 'string') {
      return { code: 'api_error', message: body.error };
    }
    if (body.error && typeof body.error === 'object') {
      return {
        code: typeof body.error.code === 'string' ? body.error.code : 'api_error',
        message: typeof body.error.message === 'string' ? body.error.message : response.statusText || 'Request failed',
      };
    }
    return { code: 'api_error', message: response.statusText || 'Request failed' };
  } catch {
    return { code: 'api_error', message: response.statusText || 'Request failed' };
  }
}

function normalizeDiscountType(value: unknown): DiscountType {
  return value === 'fixed' || value === 'percent' || value === 'bogo' ? value : 'fixed';
}

export async function apiRequest<T>(path: string, init: RequestInit = {}): Promise<T> {
  const headers = new Headers(init.headers);
  headers.set('Accept', 'application/json');
  if (init.body && !(init.body instanceof FormData)) {
    headers.set('Content-Type', 'application/json');
  }
  // Never serve stale admin content, theme, vendors, or card data from caches.
  // Use the fetch cache option instead of Cache-Control/Pragma headers so the
  // request stays a simple CORS request and avoids an extra preflight.
  const method = init.method?.toUpperCase() ?? 'GET';
  const fetchInit: RequestInit = { ...init };
  if (method === 'GET' && !fetchInit.cache) {
    fetchInit.cache = 'no-store';
  }

  // React Native fetch can otherwise park forever on a dead network. Keeping a
  // bounded wait lets the app fall back to its cached/bundled snapshot instead
  // of sitting behind a spinner.
  const controller = new AbortController();
  const timeout = setTimeout(() => controller.abort(), 10_000);
  let response: Response;
  try {
    response = await fetch(`${getApiBaseUrl()}${path.startsWith('/') ? path : `/${path}`}`, {
      ...fetchInit,
      headers,
      signal: controller.signal,
    });
  } catch (error) {
    clearTimeout(timeout);
    throw new ApiError(error instanceof Error ? error.message : 'API unreachable', 0, 'network_error');
  }

  try {
    if (!response.ok) {
      const parsed = await parseError(response);
      throw new ApiError(parsed.message, response.status, parsed.code);
    }

    if (response.status === 204) {
      return undefined as T;
    }

    return (await response.json()) as T;
  } finally {
    clearTimeout(timeout);
  }
}



function normalizeVendor(input: Record<string, unknown>): VendorListItem {
  const hasCuisine = Object.prototype.hasOwnProperty.call(input, 'cuisine');
  const discountDescription =
    (input.discountDescription as string | null | undefined) ??
    (input.discountCode ? `${String(input.name)} member discount` : null);
  // The bundled seed stores the common zero-percent discount shape as the
  // number 1 to avoid repeating the same object hundreds of times.
  const discountInput =
    input.discount === 1
      ? { type: 'percent', value: 0, label: '0% Off', description: discountDescription }
      : input.discount;
  const discount = isRecord(discountInput) ? discountInput : {};
  return {
    id: String(input.id),
    name: String(input.name),
    address: (input.address as string | null | undefined) ?? null,
    city: (input.city as string | null | undefined) ?? null,
    category: (input.category as string | null | undefined) ?? null,
    latitude: input.latitude == null ? null : Number(input.latitude),
    longitude: input.longitude == null ? null : Number(input.longitude),
    posSystem: (input.posSystem as string | null | undefined) ?? null,
    iconUrl: (input.iconUrl as string | null | undefined) ?? null,
    logoUrl: (input.logoUrl as string | null | undefined) ?? null,
    phone: (input.phone as string | null | undefined) ?? null,
    website: (input.website as string | null | undefined) ?? null,
    membersOnly: Boolean(input.membersOnly),
    discount: {
      type: normalizeDiscountType(discount.type),
      value: toNumber(discount.value),
      label: String(discount.label ?? ''),
      description: (discount.description as string | null | undefined) ?? null,
    },
    discountCode: (input.discountCode as string | null | undefined) ?? null,
    discountTerms: String(input.discountTerms ?? 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week'),
    discountDescription,
    boosted: Boolean(input.boosted),
    startsAt: (input.startsAt as string | null | undefined) ?? null,
    endsAt: (input.endsAt as string | null | undefined) ?? null,
    cardId: String(input.cardId ?? ''),
    walletUrl: input.walletUrl == null ? null : String(input.walletUrl),
    vendorType: inferVendorType(input.vendorType ?? input.vendor_type ?? input.category),
    cuisine: hasCuisine
      ? ((input.cuisine as string | null | undefined) ?? null)
      : typeof input.category === 'string'
        ? input.category.toLowerCase()
        : null,
    station: (input.station as string | null | undefined) ?? null,
  };
}

function normalizeApartment(input: Record<string, unknown>): ApartmentRecord {
  const rawType = input.listingType ?? input.listing_type;
  return {
    id: String(input.id),
    name: String(input.name),
    listingType: rawType === 'hotel' ? 'hotel' : 'apartment',
    section: (input.section as string | null | undefined) ?? null,
    station: (input.station as string | null | undefined) ?? null,
    address: (input.address as string | null | undefined) ?? null,
    city: (input.city as string | null | undefined) ?? null,
    state: (input.state as string | null | undefined) ?? null,
    zip: (input.zip as string | null | undefined) ?? null,
    phone: (input.phone as string | null | undefined) ?? null,
    website: (input.website as string | null | undefined) ?? null,
    latitude: input.latitude == null ? null : Number(input.latitude),
    longitude: input.longitude == null ? null : Number(input.longitude),
    nearRail: Boolean(input.nearRail ?? input.near_rail),
    distanceMiles: toNullableNumber(input.distanceMiles ?? input.distance_miles),
  };
}

function normalizeRealEstate(input: Record<string, unknown>): RealEstateRecord {
  return {
    id: String(input.id),
    title: String(input.title),
    description: (input.description as string | null | undefined) ?? null,
    price: toNullableNumber(input.price),
    beds: toNullableNumber(input.beds),
    baths: toNullableNumber(input.baths),
    sqft: toNullableNumber(input.sqft),
    propertyType: (input.propertyType as string | null | undefined) ?? (input.property_type as string | null | undefined) ?? null,
    listingStatus: String(input.listingStatus ?? input.listing_status ?? 'for_sale'),
    address: (input.address as string | null | undefined) ?? null,
    city: (input.city as string | null | undefined) ?? null,
    state: (input.state as string | null | undefined) ?? null,
    zip: (input.zip as string | null | undefined) ?? null,
    phone: (input.phone as string | null | undefined) ?? null,
    email: (input.email as string | null | undefined) ?? null,
    website: (input.website as string | null | undefined) ?? null,
    imageUrl: (input.imageUrl as string | null | undefined) ?? (input.image_url as string | null | undefined) ?? null,
    station: (input.station as string | null | undefined) ?? null,
    latitude: input.latitude == null ? null : Number(input.latitude),
    longitude: input.longitude == null ? null : Number(input.longitude),
  };
}

function normalizeStop(input: Record<string, unknown>): StopRecord {
  return {
    id: String(input.id),
    name: String(input.name),
    city: (input.city as string | null | undefined) ?? null,
    line: (input.line as string | null | undefined) ?? null,
    position: toNullableNumber(input.position),
    latitude: input.latitude == null ? null : Number(input.latitude),
    longitude: input.longitude == null ? null : Number(input.longitude),
    createdAt: typeof input.createdAt === 'string' ? input.createdAt : undefined,
    updatedAt: typeof input.updatedAt === 'string' ? input.updatedAt : undefined,
  };
}

const APP_STATE_DATA_KEY = 'lr.mobile.app.data';
const VERSION_CHECK_TTL_MS = 5 * 60 * 1000; // 5 minutes

type MemoSource = 'seed' | 'cache' | 'network';

// The seed is loaded lazily: requiring this large JSON file at module scope
// parses it during every cold start, even when a newer cached snapshot exists.
let bundledSeed: Record<string, unknown> | null | undefined;
let versionCache: { version: string; at: number } | null = null;
let stateMemo: { version: string; state: AppState; source: MemoSource } | null = null;
let appStateRefresh: Promise<AppState | null> | null = null;
let appStateRefreshForced = false;
let appStateBootstrap: Promise<AppState | null> | null = null;
let forceFullRefresh = false;

export function clearVersionCache(): void {
  versionCache = null;
  forceFullRefresh = true;
}

function loadBundledSeed(): Record<string, unknown> | null {
  if (bundledSeed !== undefined) return bundledSeed;
  try {
    bundledSeed = require('../assets/app-snapshot.json') as Record<string, unknown>;
  } catch {
    bundledSeed = null;
  }
  return bundledSeed;
}

function normalizeEvent(input: RssEvent): RssEvent {
  const description = input.description ?? null;
  // Legacy admin events stored their source URL as a final "Link:" line in
  // the description instead of the event_link column. Promote that URL to the
  // structured field; hide the bookkeeping line only when it is redundant.
  const linkMatch = /(?:^|\n)[ \t]*Link:[ \t]*(https?:\/\/\S+)\s*$/i.exec(description ?? '');
  const extractedLink = linkMatch?.[1] ?? null;
  const structuredLink = input.link?.trim() ? input.link.trim() : null;
  const hasDistinctStructuredLink = structuredLink != null && structuredLink !== extractedLink;
  const cleanedDescription = linkMatch && description && !hasDistinctStructuredLink
    ? description.replace(linkMatch[0], '').replace(/\n{3,}/g, '\n\n').trimEnd()
    : description;
  return {
    ...input,
    description: cleanedDescription,
    link: structuredLink ?? extractedLink ?? EVENT_LINK_FALLBACKS[input.id] ?? null,
  };
}

function normalizeAppState(raw: Record<string, unknown>): AppState {
  const stops = Array.isArray(raw.stops) ? (raw.stops as Record<string, unknown>[]).map(normalizeStop) : [];
  const cityByStop = new Map(stops.map((stop) => [stop.name, stop.city]));
  const vendors = Array.isArray(raw.vendors)
    ? (raw.vendors as Record<string, unknown>[]).map((input) => {
        const vendor = normalizeVendor(input);
        // Older snapshots omit the city when it is exactly the canonical
        // stop's city. Inferring that here also repairs partial backend rows.
        if (vendor.city == null && vendor.station) {
          vendor.city = cityByStop.get(vendor.station) ?? null;
        }
        return vendor;
      })
    : [];
  return {
    version: toNumber(raw.version),
    publishedAt: String(raw.publishedAt ?? ''),
    content: Array.isArray(raw.content) ? (raw.content as ContentBlock[]) : [],
    vendors,
    apartments: Array.isArray(raw.apartments) ? (raw.apartments as Record<string, unknown>[]).map(normalizeApartment) : [],
    realEstate: Array.isArray(raw.realEstate) ? (raw.realEstate as Record<string, unknown>[]).map(normalizeRealEstate) : [],
    events: Array.isArray(raw.events) ? (raw.events as RssEvent[]).map(normalizeEvent) : [],
    theme: (raw.theme as ThemeSettings) ?? ({} as ThemeSettings),
    stops,
    ads: Array.isArray(raw.ads) ? (raw.ads as Ad[]) : [],
  };
}

async function fetchMissingStops(state: AppState): Promise<void> {
  if (state.stops.length > 0) return;
  try {
    const stopsRaw = await apiRequest<Record<string, unknown>[]>('/stops');
    state.stops = stopsRaw.map(normalizeStop);
  } catch {
    // Backend doesn't expose /stops; continue with empty stops.
  }
}

type AppStateListener = (state: AppState) => void;
const appStateListeners = new Set<AppStateListener>();

export function subscribeAppState(listener: AppStateListener): () => void {
  appStateListeners.add(listener);
  return () => appStateListeners.delete(listener);
}

function rememberAppState(version: string, state: AppState, source: MemoSource): AppState {
  const previous = stateMemo?.state;
  setStops(state.stops ?? []);
  stateMemo = { version, state, source };
  if (previous !== state) {
    for (const listener of [...appStateListeners]) {
      try {
        listener(state);
      } catch {
        // A consumer exception must not prevent the rest of the catalog refresh.
      }
    }
  }
  return state;
}

async function readCachedSnapshot(): Promise<{ version: string; state: AppState } | null> {
  let cachedData: string | null;
  try {
    cachedData = await getItem(APP_STATE_DATA_KEY);
  } catch {
    // Android can fail to read an oversized AsyncStorage row before JSON parsing
    // is ever reached. Treat the cache as absent so network/seed fallbacks run.
    return null;
  }
  if (!cachedData) return null;
  try {
    const state = JSON.parse(cachedData) as AppState;
    // Snapshots can outlive JavaScript releases. Re-run event normalization so
    // rows cached before link extraction/fallbacks existed still gain buttons.
    state.events = Array.isArray(state.events) ? state.events.map(normalizeEvent) : [];
    setStops(state.stops ?? []);
    // Snapshots written before stops were embedded are repaired in the
    // background rather than blocking the first render on another request.
    if (!state.stops || state.stops.length === 0) {
      void fetchMissingStops(state).then(() => setStops(state.stops ?? []));
    }
    // The snapshot itself is the source of truth for its version. Using a
    // separate key can otherwise pair a new version marker with an old body
    // when one of the two writes fails.
    return { version: String(state.version ?? 0), state };
  } catch {
    return null;
  }
}

async function fetchPublishedVersion(force = false): Promise<string | null> {
  if (!force && versionCache && Date.now() - versionCache.at < VERSION_CHECK_TTL_MS) {
    return versionCache.version;
  }
  try {
    const versionRes = await apiRequest<{ version: number; publishedAt: string | null }>('/app/version');
    const version = String(versionRes.version);
    versionCache = { version, at: Date.now() };
    return version;
  } catch {
    return null;
  }
}

function persistSnapshot(state: AppState): void {
  void setItem(APP_STATE_DATA_KEY, JSON.stringify(state)).catch(() => undefined);
}

async function refreshAppState(force = false): Promise<AppState | null> {
  if (appStateRefresh) {
    if (!force || appStateRefreshForced) return appStateRefresh;
    return appStateRefresh.then(() => refreshAppState(true));
  }

  appStateRefreshForced = force;
  appStateRefresh = (async () => {
    const currentVersion = await fetchPublishedVersion(force);
    if (!currentVersion) return stateMemo?.state ?? null;

    if (!force && stateMemo?.version === currentVersion) {
      return stateMemo.state;
    }

    const cached = await readCachedSnapshot();
    if (cached && cached.version === currentVersion) {
      return rememberAppState(currentVersion, cached.state, 'cache');
    }

    try {
      const raw = await apiRequest<Record<string, unknown>>('/app');
      const state = normalizeAppState(raw);
      // Older published snapshots may not include stops. Fetch them directly
      // so the stop picker and vendor grouping work regardless.
      await fetchMissingStops(state);
      rememberAppState(currentVersion, state, 'network');
      persistSnapshot(state);
      return state;
    } catch {
      if (cached) return rememberAppState(cached.version, cached.state, 'cache');
      return stateMemo?.state ?? null;
    }
  })();

  try {
    return await appStateRefresh;
  } finally {
    appStateRefresh = null;
    appStateRefreshForced = false;
  }
}

function ensureAppStateFresh(): void {
  // Freshness is reconciliation work, not first-frame work. In particular a
  // first online launch can otherwise download, parse, and re-serialize the
  // full snapshot on the JS thread while the user is trying to scroll the
  // seed-rendered home screen.
  InteractionManager.runAfterInteractions(() => {
    void refreshAppState().catch(() => undefined);
  });
}

export async function getAppState(): Promise<AppState | null> {
  // Pull-to-refresh deliberately waits for network data; ordinary navigation
  // never does when any local snapshot is available.
  if (forceFullRefresh) {
    forceFullRefresh = false;
    const fresh = await refreshAppState(true);
    if (fresh) return fresh;
  }

  if (stateMemo) {
    ensureAppStateFresh();
    return stateMemo.state;
  }

  // Providers and the first screen often ask for the snapshot in the same
  // frame. Share one storage read + JSON parse instead of paying it twice.
  if (appStateBootstrap) return appStateBootstrap;

  appStateBootstrap = (async () => {
    // Cache-first startup: render the last published snapshot immediately and
    // reconcile it with /app/version in the background. This removes the network
    // waterfall that previously blocked every cold start.
    const cached = await readCachedSnapshot();
    if (cached) {
      rememberAppState(cached.version, cached.state, 'cache');
      ensureAppStateFresh();
      return cached.state;
    }

    // First launch: the bundled seed is local and much faster than waiting for a
    // network round trip. The background refresh replaces it with live data for
    // subsequent screens even when connectivity is slow or absent.
    const seed = loadBundledSeed();
    if (seed) {
      try {
        const state = normalizeAppState(seed);
        rememberAppState(String(state.version ?? 0), state, 'seed');
        ensureAppStateFresh();
        return state;
      } catch {
        // Fall through to the network path below.
      }
    }

    return refreshAppState(true);
  })();

  try {
    return await appStateBootstrap;
  } finally {
    appStateBootstrap = null;
  }
}

export async function listVendors(params: { category?: string; station?: string } = {}): Promise<VendorListItem[]> {
  const state = await getAppState();
  let vendors = state?.vendors ?? [];
  if (vendors.length === 0) {
    const legacy = await apiRequest<Record<string, unknown>[]>('/vendors');
    vendors = legacy.map(normalizeVendor);
  }
  if (params.category) {
    vendors = vendors.filter((v) => v.vendorType === params.category || v.category === params.category);
  }
  if (params.station) {
    vendors = vendors.filter((v) => v.station === params.station);
  }
  return vendors;
}

export async function listRealEstate(): Promise<RealEstateRecord[]> {
  const state = await getAppState();
  return state?.realEstate ?? [];
}

export async function listApartments(): Promise<ApartmentRecord[]> {
  const state = await getAppState();
  if (state?.apartments?.length) {
    return state.apartments;
  }
  const legacy = await apiRequest<Record<string, unknown>[]>('/apartments');
  return legacy.map(normalizeApartment);
}




// Fetches (creating if needed) the current member's single membership pass.

// Ensures the member's membership pass exists and returns it. `cardId` is
// accepted for backwards compatibility but ignored — there is one membership
// pass per user.





// ---- CMS content + theme --------------------------------------------------

export async function listAds(): Promise<Ad[]> {
  const state = await getAppState();
  if (state?.ads) {
    return state.ads;
  }
  return fetchCached('ads', () => apiRequest<Ad[]>('/ads'), 60 * 1000);
}

export async function getAppTheme(): Promise<ThemeSettings> {
  const state = await getAppState();
  if (state?.theme) {
    return state.theme;
  }
  return fetchCached('theme', () => apiRequest<ThemeSettings>('/settings/theme'), 5 * 60 * 1000);
}

export async function listPublishedContent(): Promise<ContentBlock[]> {
  const state = await getAppState();
  if (state?.content) {
    return state.content;
  }
  // Legacy fallback: content has its own version/cache keys.
  let currentVersion = '0';
  try {
    const versionRes = await apiRequest<{ version: number; publishedAt: string | null }>('/content/version');
    currentVersion = String(versionRes.version);
  } catch {
    // Backend unavailable; fall through to cached version below.
  }

  const CONTENT_VERSION_KEY = 'lr.mobile.publishedContent.version';
  const CONTENT_DATA_KEY = 'lr.mobile.publishedContent.data';
  const cachedVersion = await getItem(CONTENT_VERSION_KEY);
  const cachedData = await getItem(CONTENT_DATA_KEY);
  if (cachedVersion === currentVersion && cachedData) {
    try {
      return JSON.parse(cachedData) as ContentBlock[];
    } catch {
      // ignore
    }
  }

  const content = await apiRequest<ContentBlock[]>('/content');
  await setItem(CONTENT_DATA_KEY, JSON.stringify(content));
  await setItem(CONTENT_VERSION_KEY, currentVersion);
  return content;
}

export async function getEvents(): Promise<RssEvent[]> {
  const state = await getAppState();
  if (state?.events?.length) {
    return state.events;
  }
  return fetchCached('events', async () => (await apiRequest<RssEvent[]>('/events')).map(normalizeEvent), 15 * 60 * 1000);
}

// Public endpoint — records the first-run legal acceptance server-side with
// the request IP. Sends the stored bearer token when present so the row links
// to the account.
export async function recordLegalAcceptance(platform: string) {
  return apiRequest<{ recorded: boolean }>('/legal/acceptance', {
    method: 'POST',
    body: JSON.stringify({ platform }),
  });
}


export async function registerPushToken(token: string) {
  await setItem(PUSH_TOKEN_KEY, token);
  return apiRequest('/push/register', { method: 'POST', body: JSON.stringify({ token, platform: 'expo' }) });
}

export async function unregisterPushToken(token?: string) {
  const t = token ?? (await getItem(PUSH_TOKEN_KEY));
  if (!t) return;
  return apiRequest('/push/unregister', { method: 'POST', body: JSON.stringify({ token: t }) });
}



// ---- In-app admin editing -------------------------------------------------
// The app presents the first/last-name inputs as the credential fields, but the
// values are always validated server-side by the admin login endpoint.

export async function adminLogin(body: { email: string; password: string }) {
  return apiRequest<AuthResponse<AdminAuthProfile>>('/auth/admin/login', { method: 'POST', body: JSON.stringify(body) });
}

function adminHeaders(token: string): HeadersInit {
  return { Authorization: `Bearer ${token}` };
}

export async function adminListContent(token: string) {
  return apiRequest<ContentBlock[]>('/admin/content', { headers: adminHeaders(token) });
}

export async function adminCreateContent(
  token: string,
  body: { kind: ContentKind; title: string; body?: string; url?: string; position?: number; published?: boolean },
) {
  return apiRequest<ContentBlock>('/admin/content', { method: 'POST', headers: adminHeaders(token), body: JSON.stringify(body) });
}

export async function adminUpdateContent(
  token: string,
  id: string,
  body: Partial<{ kind: ContentKind; title: string; body: string; url: string; position: number; published: boolean }>,
) {
  return apiRequest<ContentBlock>(`/admin/content/${encodeURIComponent(id)}`, {
    method: 'PATCH',
    headers: adminHeaders(token),
    body: JSON.stringify(body),
  });
}

export async function adminDeleteContent(token: string, id: string) {
  return apiRequest<{ deleted: boolean }>(`/admin/content/${encodeURIComponent(id)}`, { method: 'DELETE', headers: adminHeaders(token) });
}

export async function adminSaveTheme(token: string, theme: ThemeSettings) {
  return apiRequest<ThemeSettings>('/admin/settings/theme', { method: 'PATCH', headers: adminHeaders(token), body: JSON.stringify(theme) });
}



export interface RedemptionToken {
  token: string;
  url: string;
  vendorName: string;
  discountLabel: string;
  discountDescription: string;
  terms: string;
  amountApplied: number;
  expiresAt: string;
}

export async function createRedemptionToken(vendorId: string): Promise<RedemptionToken> {
  return apiRequest<RedemptionToken>('/discounts/tokens', { method: 'POST', body: JSON.stringify({ vendorId }) });
}

export async function affirmRedemptionToken(token: string, affirmationName: string): Promise<{ ok: boolean; discountLabel: string; amountApplied: number; redemptionId: string }> {
  return apiRequest(`/discounts/tokens/${encodeURIComponent(token)}/affirm`, { method: 'POST', body: JSON.stringify({ affirmationName }) });
}

export interface PasswordResetRequest {
  message: string;
  verificationCode?: string;
}

export interface PasswordReset {
  success: boolean;
}


