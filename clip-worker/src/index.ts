export interface Env {
  APP_STORE_ID: string;
  APPLE_TEAM_ID: string;
  APP_CLIP_APP_ID: string;
  WEBSITE_URL: string;
}

// Apple App Site Association — served with a 200 + application/json, no
// redirects, so iOS can verify the appclips: associated domain for the App
// Clip and (later) applinks: universal links for the full app.
function aasa(env: Env): string {
  return JSON.stringify(
    {
      applinks: {
        apps: [],
        details: [
          {
            appIDs: [`${env.APPLE_TEAM_ID}.com.lightraildeals.app`],
            components: [{ "/": "/app", comment: "Full-app universal link entry point" }],
          },
        ],
      },
      appclips: {
        apps: [env.APP_CLIP_APP_ID],
      },
    },
    null,
    2,
  );
}

// ============================================================================
// Live clip-style data — mirrors mobile/clip/AppDelegate.swift: the fallback
// page renders the same sections the native clip shows, built from the same
// public API. Fetched server-side so the page needs no client JS and no CORS.
// ============================================================================

const API_BASE = "https://okbolfpndeakmchpznmt.supabase.co/functions/v1/router";

interface Vendor {
  id?: string | number;
  name?: string;
  vendorType?: string;
  station?: string;
  city?: string;
  address?: string;
  deal?: string;
  boosted?: boolean | number;
  latitude?: number | null;
  longitude?: number | null;
}

interface SectionRow {
  name: string;
  detail: string;
}

interface ClipSection {
  title: string;
  icon: string;
  rows: SectionRow[];
}

interface ClipData {
  vendorCount: number;
  weather: { temperature: number; emoji: string } | null;
  pins: { lat: number; lon: number }[];
  // Pools capped at 20 rows/section — dining + shopping are re-shuffled per
  // request so repeat visitors see different picks (same rule as the clip).
  sections: ClipSection[];
  theme: { brand: string; brandDark: string; brandSoft: string; ink: string; bg: string; panel: string; border: string; muted: string; subtle: string; radius: number; g0: string; g1: string };
}

type ClipTheme = ClipData["theme"];

function hexChannels(hex: string): [number, number, number] | null {
  const match = /^#?([0-9a-f]{6})$/i.exec(hex.trim());
  if (!match) return null;
  const value = Number.parseInt(match[1], 16);
  return [(value >> 16) & 255, (value >> 8) & 255, value & 255];
}

function mixHexColor(hex: string, target: string, amount: number): string {
  const from = hexChannels(hex);
  const to = hexChannels(target);
  if (!from || !to) return hex;
  return `#${from
    .map((channel, index) => Math.round(Math.min(255, Math.max(0, channel + (to[index] - channel) * amount))).toString(16).padStart(2, "0"))
    .join("")}`;
}

function rgba(hex: string, alpha: number): string {
  const channels = hexChannels(hex);
  if (!channels) return hex;
  return `rgba(${channels[0]},${channels[1]},${channels[2]},${alpha})`;
}

const DEFAULT_THEME: ClipTheme = {
  brand: "#0e7490", brandDark: "#155e75", brandSoft: "#cffafe",
  ink: "#1c1917", bg: "#fafaf9", panel: "#ffffff", border: "#e7e5e4",
  muted: "#57534e", subtle: "#a8a29e", radius: 20, g0: "#0e7490", g1: "#ea580c",
};

const SECTION_ICONS: Record<string, string> = {
  "NBA All-Star": "🏀",
  "Restaurants & Bars": "🍽️",
  "Shopping & Services": "🛍️",
  "Health & Beauty": "💅",
  Events: "📅",
  "Places to Stay": "🏨",
  "Rail Stops": "🚈",
};

// Shown at the top of the chip row + directory when the published theme has
// mode 'nba-allstar' — mirrors the app's NBA All-Star guide tab.
const ALLSTAR_SECTION: ClipSection = {
  title: "NBA All-Star",
  icon: SECTION_ICONS["NBA All-Star"],
  rows: [
    { name: "NBA All-Star Weekend", detail: "Feb. 19–21 · Downtown Phoenix" },
    { name: "NBA All-Star Weekend — final day", detail: "Feb. 28 · Phoenix" },
    { name: "Phoenix Suns home games", detail: "NBA · Downtown Phoenix" },
    { name: "Ride the rail to the game", detail: "3rd St/Jefferson & Washington stations" },
  ],
};

function boosted(v: Vendor): boolean {
  return v.boosted === true || v.boosted === 1;
}

function buildVendorSections(vendors: Vendor[]): ClipSection[] {
  const ranked = [...vendors].sort((a, b) => {
    if (boosted(a) !== boosted(b)) return boosted(a) ? -1 : 1;
    return (a.name ?? "").localeCompare(b.name ?? "");
  });
  // Mirrors the app's directory tabs — one section per real vendor bucket so
  // the preview shows the same mix the app does. vendorType is canonical.
  const defs: { title: string; types: string[] }[] = [
    { title: "Restaurants & Bars", types: ["restaurant", "bar", "cafe"] },
    { title: "Shopping & Services", types: ["boutique", "other"] },
    { title: "Health & Beauty", types: ["beauty"] },
  ];
  const sections: ClipSection[] = [];
  for (const def of defs) {
    const picks = ranked.filter((v) => def.types.includes(v.vendorType ?? ""));
    const rows = picks.slice(0, 20).map((v) => ({
      name: v.name ?? "",
      detail: [v.deal, v.station ?? v.city ?? v.address].filter((x): x is string => Boolean(x)).join(" · "),
    }));
    if (rows.length) sections.push({ title: def.title, icon: SECTION_ICONS[def.title] ?? "•", rows });
  }
  return sections;
}

function eventRows(items: unknown): SectionRow[] {
  if (!Array.isArray(items)) return [];
  return items.slice(0, 6).flatMap((i) => {
    const it = i as Record<string, unknown>;
    const title = it.title;
    if (typeof title !== "string") return [];
    const detail = typeof it.city === "string" ? it.city : typeof it.pubDate === "string" ? it.pubDate : "";
    return [{ name: title, detail }];
  });
}

function stayRows(items: unknown): SectionRow[] {
  if (!Array.isArray(items)) return [];
  return items.slice(0, 6).flatMap((i) => {
    const it = i as Record<string, unknown>;
    const name = it.name;
    if (typeof name !== "string") return [];
    const kind = it.listingType === "hotel" ? "Hotel" : "Apartment";
    const place = typeof it.station === "string" ? it.station : typeof it.city === "string" ? it.city : "";
    return [{ name, detail: [kind, place].filter(Boolean).join(" · ") }];
  });
}

function stopRows(items: unknown): SectionRow[] {
  if (!Array.isArray(items)) return [];
  return items.slice(0, 6).flatMap((i) => {
    const it = i as Record<string, unknown>;
    const name = it.name;
    if (typeof name !== "string") return [];
    const detail = [it.line, it.city].filter((x): x is string => typeof x === "string" && x.length > 0).join(" · ");
    return [{ name, detail }];
  });
}

const WMO_EMOJI: [number[], string][] = [
  [[0], "☀️"],
  [[1, 2], "🌤️"],
  [[3], "☁️"],
  [[45, 48], "🌫️"],
  [[51, 52, 53, 54, 55, 56, 57, 61, 62, 63, 64, 65, 66, 67, 80, 81, 82], "🌧️"],
  [[71, 72, 73, 75, 76, 77], "❄️"],
  [[95, 96, 97, 98, 99], "⛈️"],
];

function weatherEmoji(code: number): string {
  return WMO_EMOJI.find(([codes]) => codes.includes(code))?.[1] ?? "🌤️";
}

async function fetchJSON(url: string): Promise<unknown> {
  try {
    const res = await fetch(url, { headers: { Accept: "application/json" } });
    if (!res.ok) return null;
    return await res.json();
  } catch {
    return null;
  }
}

// Cache the processed payload in the Cache API for ~60s — parsing ~2,400
// vendors per request would burn CPU time; the API itself is edge-cached.
async function loadClipData(ctx: ExecutionContext): Promise<ClipData> {
  const cacheKey = new Request("https://lrclip.internal/fallback-data");
  const cached = await caches.default.match(cacheKey);
  if (cached) return (await cached.json()) as ClipData;

  const data: ClipData = { vendorCount: 0, weather: null, pins: [], sections: [], theme: { ...DEFAULT_THEME } };
  try {
    const [vendorPayload, events, stays, stops, weather, themeSettings] = await Promise.all([
      fetchJSON(`${API_BASE}/clip-preview`),
      fetchJSON(`${API_BASE}/events`),
      fetchJSON(`${API_BASE}/apartments`),
      fetchJSON(`${API_BASE}/stops`),
      fetchJSON(
        "https://api.open-meteo.com/v1/forecast?latitude=33.4484&longitude=-112.0740&current=temperature_2m,weather_code&temperature_unit=fahrenheit",
      ),
      fetchJSON(`${API_BASE}/settings/theme`),
    ]);
    const vendorSource = vendorPayload ?? (await fetchJSON(`${API_BASE}/vendors`));
    const preview = vendorSource as { vendors?: unknown[]; total?: number } | null;
    const list: Vendor[] = Array.isArray(vendorSource)
      ? (vendorSource as Vendor[])
      : Array.isArray(preview?.vendors)
        ? (preview.vendors as Vendor[])
        : [];
    data.vendorCount = typeof preview?.total === "number" ? preview.total : list.length;

    const ts = themeSettings as Record<string, unknown> | null;
    const brand = typeof ts?.brand === "string" ? ts.brand.trim().toLowerCase() : null;
    const grad = Array.isArray(ts?.primaryGradient) ? (ts.primaryGradient as unknown[]) : null;
    if (brand && hexChannels(brand)) {
      const normalized = brand.startsWith("#") ? brand : `#${brand}`;
      data.theme.brand = normalized;
      data.theme.brandDark = mixHexColor(normalized, "#000000", 0.2);
      data.theme.brandSoft = mixHexColor(normalized, "#ffffff", 0.88);
    }
    const gradientStart = grad?.[0];
    const gradientEnd = grad?.[1];
    if (typeof gradientStart === "string" && hexChannels(gradientStart)) data.theme.g0 = gradientStart;
    if (typeof gradientEnd === "string" && hexChannels(gradientEnd)) data.theme.g1 = gradientEnd;

    // mode:'nba-allstar' swaps the whole palette like the app does — the
    // stored brand/gradient do not apply in All-Star mode.
    const nbaAllStar = ts?.mode === "nba-allstar";
    if (nbaAllStar) {
      data.theme.brand = "#1d1160";
      data.theme.brandDark = "#150b47";
      data.theme.brandSoft = "#e9e5f8";
      data.theme.g0 = "#1d1160";
      data.theme.g1 = "#e56020";
    }

    const withCoords = list.filter(
      (v): v is Vendor & { latitude: number; longitude: number } =>
        typeof v.latitude === "number" && typeof v.longitude === "number",
    );
    // Same rule as the clip (boosted-first); when nothing is boosted, pin the
    // 8 spots nearest downtown Phoenix so the map card still renders.
    const boostedPins = withCoords.filter(boosted).slice(0, 8);
    const pins =
      boostedPins.length > 0
        ? boostedPins
        : [...withCoords]
            .sort(
              (a, b) =>
                Math.hypot(a.latitude - 33.4484, a.longitude - -112.074) -
                Math.hypot(b.latitude - 33.4484, b.longitude - -112.074),
            )
            .slice(0, 8);
    data.pins = pins.map((v) => ({ lat: v.latitude, lon: v.longitude }));

    data.sections.push(...buildVendorSections(list));
    const ev = eventRows(events);
    const st = stayRows(stays);
    const sp = stopRows(stops);
    if (ev.length) data.sections.push({ title: "Events", icon: SECTION_ICONS.Events, rows: ev });
    if (st.length) data.sections.push({ title: "Places to Stay", icon: SECTION_ICONS["Places to Stay"], rows: st });
    if (sp.length) data.sections.push({ title: "Rail Stops", icon: SECTION_ICONS["Rail Stops"], rows: sp });
    // All-Star tab goes first — top of the chip row and the listing.
    if (nbaAllStar) data.sections.unshift(ALLSTAR_SECTION);

    const current = (weather as Record<string, unknown> | null)?.current as Record<string, unknown> | undefined;
    const temp = current?.temperature_2m;
    if (typeof temp === "number") {
      data.weather = {
        temperature: Math.round(temp),
        emoji: weatherEmoji(typeof current?.weather_code === "number" ? (current.weather_code as number) : 0),
      };
    }
  } catch {
    // Whatever data we managed to collect still renders.
  }

  ctx.waitUntil(
    caches.default.put(
      cacheKey,
      new Response(JSON.stringify(data), {
        headers: { "Content-Type": "application/json", "Cache-Control": "max-age=60" },
      }),
    ),
  );
  return data;
}

function esc(s: string): string {
  return s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
}

const ROTATING = new Set(["Restaurants & Bars", "Shopping & Services"]);

function sectionHtml(section: ClipSection, rotate: boolean): string {
  const rows = [...section.rows];
  if (rotate && ROTATING.has(section.title)) rows.sort(() => Math.random() - 0.5);
  const picks = rows.slice(0, 4);
  if (!picks.length) return "";
  const anchor = section.title.toLowerCase().replace(/[^a-z]+/g, "-");
  const rowHtml = picks
    .map(
      (r) => `      <div class="row"><span class="dot"></span><div><div class="name">${esc(r.name)}</div>${
        r.detail ? `<div class="detail">${esc(r.detail)}</div>` : ""
      }</div></div>`,
    )
    .join("\n");
  return `      <span class="chip" id="${anchor}">${section.icon} ${esc(section.title)}</span>\n${rowHtml}`;
}

// Branded fallback page — Android/desktop scanners and iPhones where the App
// Clip card was dismissed land here. Mirrors the native clip's layout:
// download banner → brand header → inset hero card (+ weather chip) →
// chip row → search card → map card → live directory card → CTA card.
function fallbackPage(env: Env, data: ClipData, query: string, category: string): string {
  const storeUrl = env.APP_STORE_ID ? `https://apps.apple.com/app/id${env.APP_STORE_ID}` : env.WEBSITE_URL;
  const appStoreMeta = env.APP_STORE_ID ? `<meta name="apple-itunes-app" content="app-id=${env.APP_STORE_ID}" />` : "";
  const count = data.vendorCount > 0 ? `${data.vendorCount.toLocaleString()} deals &amp; spots along the rail` : "Deals &amp; spots along the rail";
  const weather = data.weather
    ? `<div class="weather">${data.weather.emoji} ${data.weather.temperature}&deg;</div>`
    : "";
  const chips = data.sections
    .map((s) => `<a class="nav-chip" href="#${s.title.toLowerCase().replace(/[^a-z]+/g, "-")}">${s.icon} ${esc(s.title)}</a>`)
    .join("\n        ");
  const chipRow = data.sections.length > 1 ? `    <div class="chip-row">\n        ${chips}\n    </div>` : "";
  const markers = data.pins.map((p) => `${p.lat},${p.lon},red-pushpin`).join("|");
  const mapCard = data.pins.length
    ? `    <div class="card">
      <p class="map-title">📍 Downtown Phoenix</p>
      <div class="map-frame"><img src="https://staticmap.openstreetmap.de/staticmap.php?center=33.4484,-112.0740&zoom=14&size=560x340&markers=${markers}" alt="Map of downtown Phoenix" loading="lazy" decoding="async" onerror="this.closest('.map-frame').style.display='none'" /></div>
    </div>`
    : "";
  const q = query.trim().toLowerCase();
  const filteredSections = data.sections
    .filter((section) => !category || section.title === category)
    .map((section) => ({ ...section, rows: q ? section.rows.filter((row) => `${row.name} ${row.detail}`.toLowerCase().includes(q)) : section.rows }))
    .filter((section) => section.rows.length > 0);
  // Rotation is a browse delight, but a search must be deterministic: when a
  // query matched 1–4 rows, reshuffling could discard the very row requested.
  const listings = filteredSections.map((section) => sectionHtml(section, q.length === 0)).filter(Boolean).join("\n");
  const categoryOptions = [`<option value="">All sections</option>`, ...data.sections.map((section) => `<option value="${esc(section.title)}" ${category === section.title ? "selected" : ""}>${esc(section.title)}</option>`)].join("");
  const searchCard = `    <form class="card search-card" method="get" action="/">
      <h3>Search the preview</h3>
      <p class="sub">Find places in this lightweight clip experience</p>
      <div class="search-grid"><input name="q" value="${esc(query)}" placeholder="Try pizza, coffee, boutique…" /><select name="category">${categoryOptions}</select><button type="submit">Search</button></div>
    </form>`;
  const directoryCard = listings
    ? `    <div class="card">
      <h3>Along the Light Rail</h3>
      <p class="sub">Live picks from the directory</p>
${listings}
      <p class="footer-note">See the full directory of rail-side deals when you get the app</p>
    </div>`
    : q || category
      ? `    <div class="card">
      <h3>No preview matches</h3>
      <p class="sub">Try a different search or section. The full app searches the complete directory.</p>
      <p class="footer-note"><a href="/">Clear search and filters</a></p>
    </div>`
      : "";

  return `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
${appStoreMeta}
<title>Light Rail Deals — Get the App</title>
<style>
  /* Mirrors clip/AppDelegate.swift + lib/theme.ts */
  :root {
    --brand: ${data.theme.brand};
    --brand-dark: ${data.theme.brandDark};
    --brand-soft: ${data.theme.brandSoft};
    --ink: ${data.theme.ink};
    --bg: ${data.theme.bg};
    --panel: ${data.theme.panel};
    --border: ${data.theme.border};
    --muted: ${data.theme.muted};
    --subtle: ${data.theme.subtle};
    --radius: ${data.theme.radius}px;
    --g0: ${data.theme.g0};
    --g1: ${data.theme.g1};
  }
  * { box-sizing: border-box; margin: 0; }
  body {
    font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", "Segoe UI", Roboto, sans-serif;
    background: var(--bg);
    color: var(--ink);
  }
  .screen { position: relative; z-index: 1; max-width: 420px; margin: 0 auto; padding: 10px 16px 28px; display: flex; flex-direction: column; gap: 12px; }

  .brand-header { display: flex; align-items: center; gap: 12px; padding: 4px 0; }
  .brand-header img { width: 44px; height: 44px; border-radius: 12px; background: var(--panel); }
  .brand-header h1 { font-size: 22px; font-weight: 800; letter-spacing: 0.2px; }
  .brand-header p { font-size: 13px; color: var(--muted); margin-top: 2px; }

  .hero { position: relative; height: 180px; border-radius: var(--radius); overflow: hidden; }
  .hero img.photo { width: 100%; height: 100%; object-fit: cover; display: block; }
  .hero .scrim {
    position: absolute; inset: 0;
    background: linear-gradient(to bottom, transparent 0%, rgba(23,20,18,0.18) 55%, ${rgba(data.theme.g0, 0.72)} 100%);
  }
  .hero .hero-text { position: absolute; left: 14px; bottom: 12px; }
  .hero .hero-text h2 { font-size: 20px; font-weight: 800; color: #fff; text-shadow: 0 1px 6px rgba(23,20,18,0.55); }
  .hero .hero-text p { font-size: 13px; color: rgba(255,255,255,0.95); text-shadow: 0 1px 4px rgba(23,20,18,0.5); margin-top: 2px; }
  .weather {
    position: absolute; top: 12px; right: 12px;
    font-size: 13px; font-weight: 600; color: #fff;
    background: rgba(255,255,255,0.28);
    border-radius: 999px; padding: 6px 10px;
  }

  .chip-row { display: flex; gap: 8px; overflow-x: auto; padding-bottom: 2px; scrollbar-width: none; }
  .chip-row::-webkit-scrollbar { display: none; }
  .nav-chip {
    flex: none; font-size: 13px; font-weight: 700; color: var(--ink); text-decoration: none;
    background: var(--brand-soft); border-radius: 999px; padding: 7px 12px;
  }

  .card {
    background: var(--panel); border: 1px solid var(--border); border-radius: var(--radius);
    padding: 18px; box-shadow: 0 10px 30px rgba(28,25,23,0.08);
  }
  .card h3 { font-size: 22px; font-weight: 700; }
  .card .sub { font-size: 14px; color: var(--muted); margin-bottom: 6px; }
  .map-title { font-size: 15px; font-weight: 700; }
  .map-frame { height: 170px; border-radius: 16px; overflow: hidden; margin-top: 10px; }
  .map-frame img { width: 100%; height: 100%; object-fit: cover; display: block; }

  .chip {
    display: inline-block; font-size: 13px; font-weight: 700; color: var(--ink);
    background: var(--brand-soft); border-radius: 999px; padding: 7px 12px; margin-top: 10px;
  }
  .row { display: flex; gap: 8px; align-items: flex-start; padding: 7px 0; }
  .row .dot { width: 5px; height: 5px; border-radius: 50%; background: var(--g0); margin-top: 7px; flex: none; }
  .row .name { font-size: 14px; font-weight: 600; line-height: 1.2; }
  .search-grid { display: grid; grid-template-columns: 1fr; gap: 8px; margin-top: 10px; }
  .search-grid input, .search-grid select { width: 100%; border: 1px solid var(--border); border-radius: 12px; padding: 10px 12px; font: inherit; }
  .search-grid button { border: 0; border-radius: 12px; padding: 10px 12px; color: #fff; font-weight: 800; background: linear-gradient(90deg, var(--g0), var(--g1)); }
  .row .detail { font-size: 12px; color: var(--subtle); line-height: 1.2; margin-top: 1px; }

  .footer-note {
    font-size: 12px; font-weight: 600; font-style: italic; color: var(--brand-dark);
    text-align: center; margin-top: 12px;
  }

  /* Top download banner — the clip is a preview; the full app is one tap away. */
  .get-app {
    display: flex; align-items: center; gap: 12px;
    background: linear-gradient(135deg, var(--g0), var(--g1));
    border-radius: var(--radius); padding: 14px 16px;
    box-shadow: 0 10px 30px rgba(28,25,23,0.18);
    text-decoration: none;
  }
  .get-app .ga-icon {
    flex: none; width: 40px; height: 40px; border-radius: 11px;
    background: rgba(255,255,255,0.22);
    display: flex; align-items: center; justify-content: center;
    font-size: 20px; color: #fff;
  }
  .get-app .ga-text { flex: 1; }
  .get-app .ga-title { font-size: 14px; font-weight: 800; color: #fff; }
  .get-app .ga-sub { font-size: 12px; color: rgba(255,255,255,0.88); margin-top: 1px; }
  .get-app .ga-btn {
    flex: none; font-size: 13px; font-weight: 800; color: var(--g0);
    background: #fff; border-radius: 999px; padding: 8px 14px;
  }

  .preview-note {
    display: flex; align-items: center; gap: 10px;
    background: var(--brand-soft); border: 1px solid ${rgba(data.theme.brand, 0.45)};
    border-radius: calc(var(--radius) - 6px); padding: 12px 14px;
    text-align: left;
  }
  .preview-note .note-icon {
    flex: none; width: 24px; height: 24px; border-radius: 50%;
    display: flex; align-items: center; justify-content: center;
    background: var(--brand); color: #fff; font-size: 13px; font-weight: 900;
  }
  .preview-note strong { display: block; color: var(--brand-dark); font-size: 13px; line-height: 1.3; }
  .preview-note span.note-copy { display: block; color: var(--ink); font-size: 12px; line-height: 1.35; margin-top: 3px; }

  .cta p { font-size: 15px; line-height: 1.55; color: var(--muted); text-align: center; margin-bottom: 14px; }
  .btn {
    display: block; width: 100%; text-align: center; color: #fff; text-decoration: none;
    background: linear-gradient(90deg, var(--g0), var(--g1));
    font-size: 15px; font-weight: 700; padding: 13px 0; border-radius: 16px;
  }
  .site-link { display: block; text-align: center; font-size: 14px; font-weight: 600; color: var(--brand); margin-top: 14px; text-decoration: none; }
  footer { text-align: center; color: var(--muted); font-size: 12px; padding: 8px 0 0; }
</style>
</head>
<body>
<div class="screen">
  <a class="get-app" href="${storeUrl}">
    <span class="ga-icon">📲</span>
    <span class="ga-text">
      <div class="ga-title">Get the Light Rail Deals app</div>
      <div class="ga-sub">Free on the App Store — the full Valley Metro guide</div>
    </span>
    <span class="ga-btn">Download</span>
  </a>
  <div class="preview-note" role="note">
    <span class="note-icon">i</span>
    <span>
      <strong>Preview only — this is a small part of the app.</strong>
      <span class="note-copy">Get the free app for the full directory, maps, events, deals &amp; more.</span>
    </span>
  </div>

  <div class="brand-header">
    <img src="/lr-logo.png" alt="Light Rail Deals logo" width="44" height="44" />
    <div>
      <h1>Light Rail Deals</h1>
      <p>Your guide to the Valley Metro Area</p>
    </div>
  </div>

  <div class="hero">
    <img class="photo" src="/clip-hero.jpg" alt="Downtown Phoenix skyline" fetchpriority="high" decoding="async" />
    <div class="scrim"></div>
    ${weather}
    <div class="hero-text">
      <h2>Ride the Light Rail</h2>
      <p>${count}</p>
    </div>
  </div>

${chipRow}
${searchCard}
${mapCard}
${directoryCard}

  <div class="card cta">
    <p>The Valley Metro guide — restaurants, deals, events, hotels, and train times along the light rail, all in one free app.</p>
    <a class="btn" href="${storeUrl}">Download on the App Store</a>
    <a class="site-link" href="${env.WEBSITE_URL}">lightraildeals.com</a>
  </div>
  <footer>Light Rail Deals &middot; Phoenix–Tempe–Mesa, Arizona</footer>
</div>
</body>
</html>`;
}

export default {
  async fetch(request: Request, env: Env, ctx: ExecutionContext): Promise<Response> {
    const url = new URL(request.url);

    if (url.pathname === "/.well-known/apple-app-site-association" || url.pathname === "/apple-app-site-association") {
      return new Response(aasa(env), {
        headers: {
          "Content-Type": "application/json",
          // Long-lived; Apple revalidates on its own schedule, but keep this
          // short while iterating — raise to a day once verified.
          "Cache-Control": "public, max-age=300",
        },
      });
    }

    if (url.pathname === "/healthz") {
      return new Response("ok", { headers: { "Content-Type": "text/plain" } });
    }

    const data = await loadClipData(ctx);
    return new Response(fallbackPage(env, data, url.searchParams.get("q") ?? "", url.searchParams.get("category") ?? ""), {
      headers: { "Content-Type": "text/html; charset=utf-8" },
    });
  },
} satisfies ExportedHandler<Env>;
