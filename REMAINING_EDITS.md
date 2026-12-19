# Light Rail Deals v1.0.6 — remaining implementation notes

## Completed locally
- Fixed `.github/workflows/vendor-sweep.yml` cron syntax and hardened `scripts/vendor_sweep.mjs` token validation.
- Remediated root and mobile npm audit findings; both audits currently report zero vulnerabilities.
- Audited all 2,364 approved vendor rows, generated `backend/src/db/migrations/041_vendor_alignment.sql`, dry-ran it, then applied it transactionally with `_backup_vendors_alignment_041` as the pre-update backup.
- Live approved vendor distribution is now: restaurant 846, bar 293, cafe 237, boutique 197, beauty 224, other 567.
- Separated Health & Beauty from Shopping in `mobile/app/(tabs)/shopping.tsx`.
- Made directory type pills visible on non-restaurant directory pages and made `All` reset category/cuisine sub-filters.
- Updated live vendor-type inference in the mobile app and Supabase router.
- Bumped the app to 1.0.6; iOS buildNumber is 4 and Android versionCode is 5.
- Added a universal search screen, sidebar entry, home-screen search bar, and query handoff support for business/stay directories.
- `mobile/app/(tabs)/events.tsx` and `real-estate.tsx` have text search + `q` query-param handoff (param-sync effects refactored to render-phase adjust; lint-clean).
- `mobile/app/(tabs)/search.tsx` passes TypeScript and lint.
- Sidebar (`components/CollapsibleSidebar.tsx`): Home + Search moved out of the nav list into a `QUICK_ACTIONS` icon-button row at the top of the panel; `PRIMARY_ITEMS` now starts at Events.
- Home (`app/(tabs)/index.tsx`): the Explore `Card` sits directly below the `ImageBackground` hero, before the search card. Pre-existing user edit to the hero greeting preserved.
- `lib/search.ts`: added `TOKEN_SYNONYMS` (~60 LR-tailored entries: barber, nails, taco, bbq, rail/train, dbacks/suns/cardinals, etc.), `tokenVariants()` (ies→y, es, s plural/singular), apostrophe stripping in `normalizeSearchText`. Public API unchanged (`searchScore`, `matchesSearch`) — every search consumer benefits automatically.
- `components/SimpleListPicker.tsx`: rewritten as a compact anchored dropdown (ported from socialscottsdale `FilterDropdown.tsx` — `measureInWindow` anchor, opens below/flips above, brand-tinted trigger when selected, LiquidGlass/BlurView fallbacks). Same props, so all callers benefit.
- `components/BusinessDirectory.tsx`: curated `categoryGroups` config (`{label, pattern}[]` with `__other__` fallback), 200ms search debounce, `searchHint` per page, "N matches · M total" row + Clear-filters button, per-group Show-more pagination (`PAGE_SIZE=30`), empty-state banner with clear button. **All filters are anchored dropdowns** — cuisine-family picker (`cuisineGroupEntries`), nested cuisine picker, category picker, type picker (`typeEntries` + `typeLabel` config), and `StopPicker`; no filter pill rows remain. Type matching shared via `vendorMatchesTypeOption`.
- `shopping.tsx`: `typeOptions: []` — removed the Boutique Shops/More Shops split; the category dropdown carries all applicable categories.
- `restaurants.tsx`: type filter kept (Restaurant/Bar/Cafe) now as a "Dining Type" dropdown.
- Curated groups wired into `shopping.tsx`, `beauty.tsx`, `restaurants.tsx` (patterns grounded in live category data).
- `ListingDirectory.tsx`: `?q=` handoff kept; benefits from upgraded `searchScore` automatically.
- `supabase/functions/router/index.ts`: added `GET /api/clip-preview` (trimmed vendor fields + `total`) for the App Clip + clip-worker.

## App Clip scaffold (built files not yet compiled — user will supply build for size check)
- `mobile/clip/AppDelegate.swift`: single-file SwiftUI clip `@main`; LR teal `#0e7490` / copper `#ea580c` palette; fetches `/clip-preview`, `/settings/theme`, `/events`; Phoenix open-meteo weather; SKOverlay "Get the App"; downtown Phoenix map center.
- `mobile/clip/clipMods.js` + `clipMods.test.js`: Podfile rewrite, clip-target pruning (strips shell phases/Images.xcassets, `ALWAYS_EMBED_SWIFT_STANDARD_LIBRARIES=NO`), asset/catalog writer, plist patcher (scene manifest + NSMotionUsageDescription). All checks pass (`node mobile/clip/clipMods.test.js`).
- `mobile/app.config.js`: `APP_CLIP=1` env flag, `react-native-app-clip` plugin (name "Light Rail Deals", bundleIdSuffix `Lightrailclip`, iOS 16.4), `clipNativeProject`/`clipPlistPatch` registered before the plugin (LIFO order — see comments), `fixClipExtensionEntitlements` (same entitlements-leak fix as the widget).
- `mobile/package.json`: `react-native-app-clip@^0.9.3` installed.
- `mobile/eas.json`: `APP_CLIP=1` + `EXPO_NO_CAPABILITY_SYNC=1` in preview + production env.
- `clip-worker/` (new, Cloudflare): AASA at `/.well-known/apple-app-site-association`, branded fallback HTML page with live sections (mirrors the clip), static-asset hero/logo in `public/`. Vars: `APPLE_TEAM_ID=UWG9ZHJ599`, `APP_CLIP_APP_ID=UWG9ZHJ599.com.lightraildeals.app.Lightrailclip`, `APP_STORE_ID=6806872190` (CTAs + `apple-itunes-app` meta now point at the real App Store listing), `WEBSITE_URL=https://lightraildeals.com`. Honors `mode:'nba-allstar'` from `/settings/theme`: full NBA palette swap + "NBA All-Star" section first in the chip row and listing. `dev-server.mjs` is a wrangler-dev stand-in (workerd.exe is blocked by Application Control on this machine; `NBA_PREVIEW=1` forces the mode locally). NOT deployed — needs consent + an `appclip…` hostname decision.

## In-flight verification (v1.0.6 pass)
- Mobile typecheck: clean. Mobile lint: 0 errors / 0 warnings. Backend typecheck: clean.
- npm audit: root + mobile both 0 vulnerabilities (semver ReDoS fixed via `npm audit fix`).
- `npx expo export --platform web`: clean — 37 static routes exported.
- Expo web preview: running at http://localhost:8081.
- `scripts/vendor_sweep.mjs`: switched from geocoding/v5 (`mapbox.places`, ~90% false-positive rate) to the Search Box API (`/search/searchbox/v1/forward`, `types=poi`) — smoke test now flags ~30% with real replacements. Full sweep running in background → writes `out/report.md` + `out/vendor_sweep.sql` (DELETEs + replacement INSERTs; never auto-executed). **Note:** `MAPBOX_ACCESS_TOKEN` in `backend/.env` holds a non-Mapbox value (starts `cfu`, likely a Cloudflare token — 401s); the real `pk.` token lives in `mobile/.env`.

## Remaining feature work
- Personalized home: optional preference-controlled layout ordering remains.
- Settings personalization: persistent controls for home layout/content density remain.
- NBA All-Star mode: dedicated `/all-star` tab screen added (weekend schedule from the AZ calendar + trip links); sidebar injects 🏀 NBA All-Star at the top of the tab list when enabled; `all-star` tab entries added to `NBA_ALLSTAR_THEME_SETTINGS`, `DEFAULT_THEME_SETTINGS`, and server `DEFAULT_THEME`; home guide card links to it; clip + clip-worker prepend a matching section. Remaining: verify purple/orange theme visually in light and dark mode.
- App Clip: compile + validate < 10 MB (user supplies build); then deploy `clip-worker` at an `appclip…` host.
- Apply `out/vendor_sweep.sql` after reviewing `out/report.md`.

## Operational constraints
- Do not commit or push until the user explicitly asks.
- `mobile/app/(tabs)/index.tsx` had a pre-existing user edit to the hero greeting; preserve it.
- `scripts/make_directory.py` is untracked user work; do not overwrite or remove it.
- Never commit secrets. Supabase and Cloudflare tokens must remain out of source files.
