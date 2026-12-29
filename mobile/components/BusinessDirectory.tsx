import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { InteractionManager, Platform, Pressable, RefreshControl, SectionList, Switch, Text, View, useWindowDimensions } from 'react-native';
import { useFocusEffect, useLocalSearchParams } from 'expo-router';
import type { LocationObject } from 'expo-location';
import { AppButton, Banner, BrandHeader, Card, FieldInput, GlassCard, Pill, Screen, SectionTitle, Spinner } from '@/components/Ui';
import { AdBanner } from '@/components/AdBanner';
import { BusinessModal } from '@/components/BusinessModal';
import { SimpleListPicker } from '@/components/SimpleListPicker';
import { clearVersionCache, listVendors, subscribeAppState } from '@/lib/api';
import { useThemeColors } from '@/lib/useThemeColors';
import { useDynamicType } from '@/lib/dynamicType';
import { useFavorites } from '@/lib/favorites';
import { posthog } from '@/lib/posthog';
import MapView, { Marker, type Region } from '@/components/MapView';
import { StopPicker } from '@/components/StopPicker';
import { ScrollToTopButton } from '@/components/ScrollToTopButton';
import { compareStops, findStop, getStops } from '@/lib/stops';
import { searchScore } from '@/lib/search';
import type { VendorListItem } from '@/lib/types';


export type DirectoryTypeOption = {
  label: string;
  /** vendorType values matched by this filter; null matches every page type. */
  types: string[] | null;
  /** vendor.category substrings matched by this filter (services pages). */
  categories?: string[];
  /** Legacy deep-link values (?type=...) that should select this option. */
  aliases?: string[];
};

export type DirectoryCategoryGroup = {
  label: string;
  /** vendor.category strings matched by this curated group. */
  pattern: RegExp;
};

export type DirectoryConfig = {
  /** vendorType values that belong to this page. */
  vendorTypes: string[];
  /** Type filters merged into the cuisine dropdown (and matched by ?type= deep links). */
  typeOptions: DirectoryTypeOption[];
  /** Offer the cuisine dropdown (restaurants pages). */
  cuisineFilter?: boolean;
  /** Screen layout: 'restaurants' = filters first, map last; 'directory' = map first. */
  layout?: 'restaurants' | 'directory';
  /** Label for a category dropdown populated from vendor.category values. */
  categoryDropdown?: string;
  /** Curated category groups; replaces raw vendor.category strings in the dropdown. */
  categoryGroups?: DirectoryCategoryGroup[];
  /** Search field placeholder hint (e.g. 'Try "pizza" or "sushi"'). */
  searchHint?: string;
  /** Group the list by vendor city instead of rail stop. */
  groupByCity?: boolean;
  /** City sections to always show first, in order (groupByCity only). */
  cityOrder?: string[];
};

// The five primary cuisine families from the restructure spec. Each cuisine
// string in the data is matched into a family; tapping a family reveals the
// actual cuisine sub-types present in the results.
const MAP_MARKER_LIMIT = 80;
const PAGE_SIZE = 30;

type LocationModule = typeof import('expo-location');

function getLocationModule(): LocationModule {
  // Geolocation is deferred until after the directory is interactive; loading
  // the native location module should not be part of route evaluation.
  // eslint-disable-next-line @typescript-eslint/no-require-imports
  return require('expo-location') as LocationModule;
}

const CUISINE_GROUPS: { label: string; pattern: RegExp }[] = [
  { label: 'American', pattern: /american|bbq|bar-?b-?que|burger|steak|seafood|southern|comfort|wing|diner|breakfast|brunch|sandwich|cajun|smash|deli|smok/i },
  { label: 'Mexican', pattern: /mexican|tex-?mex|taco|burrito|taquer|southwest|latin|mariscos/i },
  { label: 'Italian', pattern: /italian|pizza|pasta|pizzeria/i },
  { label: 'Mediterranean', pattern: /mediterranean|greek|turkish|lebanese|middle east|shawarma|falafel|kebab/i },
  { label: 'Asian', pattern: /chinese|japanese|korean|thai|vietnam|indian|filipino|sushi|ramen|pho|asian|laotian|hawaiian|dim sum|malaysian|indonesian|tibetan|nepalese/i },
];

function vendorMatchesTypeOption(vendor: VendorListItem, option: DirectoryTypeOption): boolean {
  if (option.types && !option.types.map((t) => t.toLowerCase()).includes((vendor.vendorType ?? '').toLowerCase())) {
    return false;
  }
  if (
    option.categories?.length &&
    !option.categories.some((c) => (vendor.category ?? '').toLowerCase().includes(c.toLowerCase()))
  ) {
    return false;
  }
  return true;
}

function distanceKm(lat1: number, lon1: number, lat2: number, lon2: number) {
  const R = 6371;
  const dLat = ((lat2 - lat1) * Math.PI) / 180;
  const dLon = ((lon2 - lon1) * Math.PI) / 180;
  const a =
    Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos((lat1 * Math.PI) / 180) * Math.cos((lat2 * Math.PI) / 180) * Math.sin(dLon / 2) * Math.sin(dLon / 2);
  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - Math.min(1, a)));
  return R * c;
}

function formatDistance(km: number): string {
  if (km < 1) return `${Math.round(km * 1000)} m`;
  return `${km.toFixed(1)} km`;
}

function formatTimeRemaining(endsAt: string | null): string | null {
  if (!endsAt) return null;
  const diff = new Date(endsAt).getTime() - Date.now();
  if (diff <= 0) return 'Ended';
  const hours = Math.floor(diff / 3600000);
  const minutes = Math.floor((diff % 3600000) / 60000);
  if (hours > 24) {
    const days = Math.floor(hours / 24);
    return `${days}d ${hours % 24}h left`;
  }
  return `${hours}h ${minutes}m left`;
}

function initialRegion(vendors: VendorListItem[]): Region {
  const withCoords = vendors.filter((v) => v.latitude != null && v.longitude != null);
  if (withCoords.length === 0) {
    return { latitude: 33.45, longitude: -112.07, latitudeDelta: 0.5, longitudeDelta: 0.5 };
  }
  const first = withCoords[0];
  return { latitude: first.latitude!, longitude: first.longitude!, latitudeDelta: 0.2, longitudeDelta: 0.2 };
}

type Props = {
  title: string;
  subtitle: string;
  config: DirectoryConfig;
  adSlot?: number;
};

type DirectoryRow = VendorListItem | { id: string; empty: true; station: string };
type DirectorySection = {
  station: string;
  stationLine: string | null;
  items: VendorListItem[];
  collapsed: boolean;
  data: DirectoryRow[];
};

// Shared business directory used by the Restaurants & Bars and Shopping pages.
// Renders the map, stop picker, filters, station-grouped list, and the
// closeable BusinessModal when a business is tapped.
export function BusinessDirectory({ title, subtitle, config, adSlot = 2 }: Props) {
  const colors = useThemeColors();
  const { effectiveScale } = useDynamicType();
  const { width, height } = useWindowDimensions();
  const mapHeight = Math.min(280, Math.max(180, width * 0.45));
  const { favorites, toggle: toggleFavorite, isFavorite } = useFavorites();
  const searchParams = useLocalSearchParams<{ type?: string; q?: string }>();
  const [vendors, setVendors] = useState<VendorListItem[]>([]);
  const [cuisineFilter, setCuisineFilter] = useState<string>('');
  const [categoryFilter, setCategoryFilter] = useState<string>('');
  const [cuisineGroup, setCuisineGroup] = useState<string | null>(null);
  const [selectedVendor, setSelectedVendor] = useState<VendorListItem | null>(null);
  const [search, setSearch] = useState('');
  // The applied term — debounced while typing so the list doesn't re-filter
  // on every keystroke over an 800+ vendor dataset.
  const [searchTerm, setSearchTerm] = useState('');
  const [loading, setLoading] = useState(true);
  const [refreshing, setRefreshing] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [location, setLocation] = useState<LocationObject | null>(null);
  const [region, setRegion] = useState<Region | null>(null);
  const [sortByFavorites, setSortByFavorites] = useState(false);
  const [, setLocationPermission] = useState(false);
  const [bLineFirst] = useState(false);
  const [collapsedStations, setCollapsedStations] = useState<Set<string>>(new Set());
  // Per-group "show more" pagination: each station/city section renders the
  // first PAGE_SIZE rows and grows by a page on demand.
  const [shownByGroup, setShownByGroup] = useState<Record<string, number>>({});
  // Stops the user jumped to that have no businesses — rendered as empty
  // sections so "Jump to a stop" always lands somewhere meaningful.
  const [revealedStops, setRevealedStops] = useState<Set<string>>(new Set());
  const [jumpedStation, setJumpedStation] = useState<string | null>(null);
  const listRef = useRef<SectionList<DirectoryRow, DirectorySection>>(null);
  const jumpTargetRef = useRef<{ station: string; at: number; attempts: number } | null>(null);
  const listSectionsRef = useRef<DirectorySection[]>([]);
  const scrollYRef = useRef(0);
  const [jumpRequest, setJumpRequest] = useState<{ station: string; at: number } | null>(null);
  const [showScrollTop, setShowScrollTop] = useState(false);

  const pageVendorTypes = useMemo(() => new Set(config.vendorTypes.map((t) => t.toLowerCase())), [config.vendorTypes]);

  const pageVendors = useMemo(
    () => vendors.filter((v) => pageVendorTypes.has((v.vendorType ?? 'other').toLowerCase())),
    [vendors, pageVendorTypes],
  );

  const applyVendorData = useCallback((data: VendorListItem[]) => {
    setVendors(data);
    setSelectedVendor((prev) => (prev ? data.find((v) => v.id === prev.id) ?? null : null));
    setRegion((prev) => prev ?? initialRegion(data));
  }, []);

  const load = useCallback(async () => {
    setError(null);
    try {
      applyVendorData(await listVendors());
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Unable to load vendors');
    }
  }, [applyVendorData]);

  useEffect(() => subscribeAppState((state) => applyVendorData(state.vendors)), [applyVendorData]);

  useFocusEffect(
    useCallback(() => {
      const type = searchParams.type;
      if (typeof type === 'string' && type) {
        const match = config.typeOptions.find((o) => o.label === type || o.aliases?.includes(type));
        if (match) {
          // Dining types live in the cuisine dropdown: select the merged
          // entry (or reset it for the types:null "All" option).
          setCuisineGroup(match.types === null ? null : match.label);
          setCuisineFilter('');
        }
      }
      let active = true;
      setLoading(true);
      void load().finally(() => {
        if (active) setLoading(false);
      });
      return () => {
        active = false;
      };
    }, [load, searchParams.type, config.typeOptions]),
  );

  // Sync the ?q= deep-link param into the search box by adjusting state during
  // render — React's recommended alternative to syncing in an effect.
  const [lastQueryParam, setLastQueryParam] = useState<string | undefined>(undefined);
  if (typeof searchParams.q === 'string' && searchParams.q !== lastQueryParam) {
    setLastQueryParam(searchParams.q);
    setSearch(searchParams.q);
    setSearchTerm(searchParams.q);
  }

  useEffect(() => {
    const id = setTimeout(() => setSearchTerm(search.trim()), 200);
    return () => clearTimeout(id);
  }, [search]);

  useEffect(() => {
    if (Platform.OS === 'web') return;
    let active = true;
    const task = InteractionManager.runAfterInteractions(() => {
      void (async () => {
        try {
          const Location = getLocationModule();
          const { status } = await Location.requestForegroundPermissionsAsync();
          if (!active) return;
          setLocationPermission(status === 'granted');
          if (status !== 'granted') return;
          const current = await Location.getCurrentPositionAsync({});
          if (!active) return;
          setLocation(current);
          setRegion({
            latitude: current.coords.latitude,
            longitude: current.coords.longitude,
            latitudeDelta: 0.12,
            longitudeDelta: 0.12,
          });
        } catch {
          if (active) setLocationPermission(false);
        }
      })();
    });
    return () => {
      active = false;
      task.cancel();
    };
  }, []);

  async function onRefresh() {
    setRefreshing(true);
    clearVersionCache();
    await load();
    setRefreshing(false);
  }

  const cuisineOptions = useMemo(() => {
    const set = new Set<string>();
    for (const v of pageVendors) {
      if (v.cuisine) set.add(v.cuisine);
    }
    return Array.from(set).sort((a, b) => a.localeCompare(b));
  }, [pageVendors]);

  const groupCuisines = useMemo(() => {
    if (!cuisineGroup) return [];
    if (cuisineGroup === 'Other') {
      return cuisineOptions.filter((c) => !CUISINE_GROUPS.some((g) => g.pattern.test(c)));
    }
    const group = CUISINE_GROUPS.find((g) => g.label === cuisineGroup);
    return group ? cuisineOptions.filter((c) => group.pattern.test(c)) : [];
  }, [cuisineGroup, cuisineOptions]);

  // When the cuisine dropdown selection matches a dining-type option (e.g.
  // 'Bar'), it filters by vendorType instead of cuisine family.
  const cuisineTypeOption = useMemo(
    () =>
      cuisineGroup
        ? config.typeOptions.find((o) => o.types !== null && o.label === cuisineGroup) ?? null
        : null,
    [cuisineGroup, config.typeOptions],
  );

  // Dropdown entries for the merged cuisine filter: the page's dining-type
  // options first, then cuisine families — each family counts vendors whose
  // cuisine value falls inside it; 'Other' buckets the rest.
  const cuisineGroupEntries = useMemo(() => {
    const typeEntries = config.typeOptions
      .filter((o) => o.types !== null)
      .map((o) => ({
        value: o.label,
        label: o.label,
        count: pageVendors.filter((v) => vendorMatchesTypeOption(v, o)).length,
      }))
      .filter((e) => e.count > 0);
    const countFor = (cuisines: string[]) =>
      pageVendors.filter(
        (v) => v.cuisine && cuisines.some((c) => c.toLowerCase() === v.cuisine!.toLowerCase()),
      ).length;
    const entries = CUISINE_GROUPS.map((g) => ({
      value: g.label,
      label: g.label,
      count: countFor(cuisineOptions.filter((c) => g.pattern.test(c))),
    })).filter((e) => e.count > 0);
    const otherCount = countFor(cuisineOptions.filter((c) => !CUISINE_GROUPS.some((g) => g.pattern.test(c))));
    if (otherCount > 0) entries.push({ value: 'Other', label: 'Other', count: otherCount });
    return [...typeEntries, ...entries];
  }, [cuisineOptions, pageVendors, config.typeOptions]);

  const categoryOptions = useMemo(() => {
    const set = new Set<string>();
    for (const v of pageVendors) {
      if (v.category?.trim()) set.add(v.category.trim());
    }
    return Array.from(set).sort((a, b) => a.localeCompare(b));
  }, [pageVendors]);

  // When the page config provides curated groups, the category dropdown shows
  // those instead of raw source-category strings; 'Other' buckets vendors whose
  // category matches no group.
  const categoryEntries = useMemo(() => {
    if (config.categoryGroups?.length) {
      const entries = config.categoryGroups
        .map((group) => ({
          value: group.label,
          label: group.label,
          count: pageVendors.filter((v) => group.pattern.test(v.category ?? '')).length,
        }))
        .filter((entry) => entry.count > 0);
      const otherCount = pageVendors.filter(
        (v) => v.category?.trim() && !config.categoryGroups!.some((g) => g.pattern.test(v.category ?? '')),
      ).length;
      if (otherCount > 0) entries.push({ value: '__other__', label: 'Other', count: otherCount });
      return entries;
    }
    return categoryOptions.map((c) => ({
      value: c,
      label: c,
      count: pageVendors.filter((v) => (v.category ?? '').trim() === c).length,
    }));
  }, [config.categoryGroups, pageVendors, categoryOptions]);

  const filteredVendors = useMemo(() => {
    const term = searchTerm.trim();
    let scored: Map<string, number> | null = null;
    let list = pageVendors;
    if (term) {
      scored = new Map();
      list = pageVendors.filter((v) => {
        const s = searchScore([v.name, v.cuisine, v.station, v.address, v.city, v.category], term);
        if (s == null) return false;
        scored!.set(v.id, s);
        return true;
      });
      if (scored.size) {
        list = [...list].sort((a, b) => scored!.get(a.id)! - scored!.get(b.id)!);
      }
    }
    if (cuisineTypeOption) {
      list = list.filter((v) => vendorMatchesTypeOption(v, cuisineTypeOption));
    }
    if (!cuisineTypeOption && cuisineFilter) {
      list = list.filter((v) => (v.cuisine ?? '').toLowerCase() === cuisineFilter.toLowerCase());
    }
    if (!cuisineTypeOption && !cuisineFilter && cuisineGroup) {
      if (cuisineGroup === 'Other') {
        list = list.filter((v) => !v.cuisine || !CUISINE_GROUPS.some((g) => g.pattern.test(v.cuisine ?? '')));
      } else {
        const group = CUISINE_GROUPS.find((g) => g.label === cuisineGroup);
        if (group) list = list.filter((v) => v.cuisine != null && group.pattern.test(v.cuisine ?? ''));
      }
    }
    if (categoryFilter) {
      const groups = config.categoryGroups;
      if (groups?.length) {
        if (categoryFilter === '__other__') {
          list = list.filter((v) => v.category?.trim() && !groups.some((g) => g.pattern.test(v.category ?? '')));
        } else {
          const group = groups.find((g) => g.label === categoryFilter);
          list = group ? list.filter((v) => group.pattern.test(v.category ?? '')) : list;
        }
      } else {
        const needle = categoryFilter.toLowerCase();
        list = list.filter((v) => (v.category ?? '').toLowerCase() === needle);
      }
    }
    return list;
  }, [pageVendors, searchTerm, cuisineFilter, cuisineGroup, cuisineTypeOption, categoryFilter, config.categoryGroups]);

  const groupedVendors = useMemo(() => {
    const groups = new Map<string, VendorListItem[]>();
    const sortItems = (arr: VendorListItem[]) => {
      const favoriteSet = new Set(favorites);
      arr.sort((a, b) => {
        if (sortByFavorites) {
          const af = favoriteSet.has(a.id) ? -1 : 1;
          const bf = favoriteSet.has(b.id) ? -1 : 1;
          if (af !== bf) return af - bf;
        }
        if (a.boosted !== b.boosted) return a.boosted ? -1 : 1;
        return a.name.localeCompare(b.name);
      });
    };
    if (config.groupByCity) {
      const order = config.cityOrder ?? [];
      for (const city of order) groups.set(city, []);
      for (const v of filteredVendors) {
        const key = v.city?.trim() || 'Other';
        if (!groups.has(key)) groups.set(key, []);
        groups.get(key)!.push(v);
      }
      for (const arr of groups.values()) sortItems(arr);
      const rank = (name: string) => {
        const i = order.findIndex((c) => c.toLowerCase() === name.toLowerCase());
        return i < 0 ? order.length : i;
      };
      return new Map(
        [...groups.entries()].sort((a, b) => rank(a[0]) - rank(b[0]) || a[0].localeCompare(b[0])),
      );
    }
    for (const v of filteredVendors) {
      // Use the canonical stop name when available, otherwise fall back to the
      // vendor's own station label so vendors are still grouped by stop rather
      // than all collapsing into a single "Other" bucket.
      const key = findStop(v.station)?.name ?? (v.station?.trim() || 'Other');
      if (!groups.has(key)) groups.set(key, []);
      groups.get(key)!.push(v);
    }
    // Empty sections for stops the user jumped to with no businesses.
    for (const stop of revealedStops) {
      if (!groups.has(stop)) groups.set(stop, []);
    }
    for (const arr of groups.values()) sortItems(arr);
    const lineRank = (station: string) => {
      const line = findStop(station)?.line;
      const rank = line === 'A Line' ? 0 : line === 'B Line' ? 1 : 2;
      return bLineFirst && rank < 2 ? 1 - rank : rank;
    };
    return new Map(
      [...groups.entries()].sort((a, b) => lineRank(a[0]) - lineRank(b[0]) || compareStops(a[0], b[0])),
    );
  }, [filteredVendors, sortByFavorites, favorites, bLineFirst, revealedStops, config.groupByCity, config.cityOrder]);

  const listSections = useMemo<DirectorySection[]>(
    () =>
      Array.from(groupedVendors.entries()).map(([station, items]) => {
        const collapsed = collapsedStations.has(station);
        return {
          station,
          stationLine: findStop(station)?.line ?? null,
          items,
          collapsed,
          data:
            items.length === 0
              ? [{ id: `empty-${station}`, empty: true as const, station }]
              : collapsed
                ? []
                : items.slice(0, shownByGroup[station] ?? PAGE_SIZE),
        };
      }),
    [groupedVendors, collapsedStations, shownByGroup],
  );

  useEffect(() => {
    listSectionsRef.current = listSections;
  }, [listSections]);

  const stopEntries = useMemo(() => {
    const counts = new Map<string, number>();
    const cities = new Map<string, string | null>();
    for (const v of pageVendors) {
      const canonical = findStop(v.station)?.name;
      const key = canonical ?? v.station?.trim();
      if (!key) continue;
      counts.set(key, (counts.get(key) ?? 0) + 1);
      if (canonical) {
        const stop = findStop(v.station);
        if (stop?.city) cities.set(key, stop.city);
      }
    }
    const knownStops = getStops();
    const entries = knownStops.map((stop) => ({
      stop: stop.name,
      count: counts.get(stop.name) ?? 0,
      city: stop.city,
    }));
    // Include stops that have vendors but aren't in the canonical stops list
    // (e.g. when the snapshot didn't include stops but /stops was fetched).
    for (const [name, count] of counts) {
      if (!knownStops.some((s) => s.name === name)) {
        entries.push({ stop: name, count, city: cities.get(name) ?? null });
      }
    }
    return entries;
  }, [pageVendors]);

  const sortedVendors = useMemo(() => {
    const list = [...filteredVendors];
    const favoriteSet = new Set(favorites);
    list.sort((a, b) => {
      if (sortByFavorites) {
        const af = favoriteSet.has(a.id) ? -1 : 1;
        const bf = favoriteSet.has(b.id) ? -1 : 1;
        if (af !== bf) return af - bf;
      }
      if (!location) return a.name.localeCompare(b.name);
      const aHasCoords = a.latitude != null && a.longitude != null;
      const bHasCoords = b.latitude != null && b.longitude != null;
      if (aHasCoords && bHasCoords) {
        return (
          distanceKm(location.coords.latitude, location.coords.longitude, a.latitude!, a.longitude!) -
          distanceKm(location.coords.latitude, location.coords.longitude, b.latitude!, b.longitude!)
        );
      }
      if (aHasCoords !== bHasCoords) return aHasCoords ? -1 : 1;
      return a.name.localeCompare(b.name);
    });
    return list;
  }, [filteredVendors, location, sortByFavorites, favorites]);

  const toggleStation = useCallback((station: string) => {
    setCollapsedStations((prev) => {
      const next = new Set(prev);
      if (next.has(station)) next.delete(station);
      else next.add(station);
      return next;
    });
  }, []);

  const jumpToStation = useCallback((station: string) => {
    // Rendering every expanded station makes a far jump expensive because the
    // virtualized list must measure thousands of pixels before it can land.
    // Collapse the other sections instead: the rail-stop order is unchanged,
    // the destination stays expanded, and users can reopen any section inline.
    setJumpedStation(station);
    setCollapsedStations(() => {
      const next = new Set<string>();
      for (const stop of getStops()) {
        if (stop.name !== station) next.add(stop.name);
      }
      for (const section of listSectionsRef.current) {
        if (section.station !== station) next.add(section.station);
      }
      return next;
    });
    // If the stop has no businesses, reveal an empty section for it so the
    // jump lands on real content instead of silently no-oping.
    setRevealedStops((prev) => {
      if (prev.has(station)) return prev;
      const next = new Set(prev);
      next.add(station);
      return next;
    });
    // Center the map on the stop as well so the jump is always visible.
    const stop = findStop(station);
    if (stop?.latitude != null && stop?.longitude != null) {
      setRegion({ latitude: stop.latitude, longitude: stop.longitude, latitudeDelta: 0.02, longitudeDelta: 0.02 });
    }
    const at = Date.now();
    jumpTargetRef.current = { station, at, attempts: 0 };
    setJumpRequest({ station, at });
  }, []);

  const attemptJumpScroll = useCallback(function attemptJump() {
    const target = jumpTargetRef.current;
    if (!target) return;
    const sectionIndex = listSectionsRef.current.findIndex((section) => section.station === target.station);
    if (sectionIndex < 0) return;
    try {
      listRef.current?.scrollToLocation({ sectionIndex, itemIndex: 0, animated: false, viewOffset: 8 });
    } catch {
      if (target.attempts < 40) {
        target.attempts += 1;
        setTimeout(attemptJump, 100);
      }
    }
  }, []);

  const handleScrollToIndexFailed = useCallback(
    (info: { index: number; averageItemLength: number }) => {
      const target = jumpTargetRef.current;
      if (!target) return;
      // VirtualizedSectionList cannot jump directly to an unmeasured far-away
      // row. Use the live average-height estimate, but always make forward
      // progress too; early averages can underestimate long lists and otherwise
      // repeated retries would keep scrolling to the same offset.
      const estimated = Math.max(info.averageItemLength * info.index - 8, 0);
      const current = scrollYRef.current;
      const minimumForwardStep = Math.max(height * 0.9, 500);
      const nextY = Math.max(estimated, current + minimumForwardStep);
      scrollYRef.current = nextY;
      listRef.current?.getScrollResponder()?.scrollTo({ y: nextY, animated: false });
      if (target.attempts < 40) {
        target.attempts += 1;
        setTimeout(attemptJumpScroll, 100);
      }
    },
    [attemptJumpScroll, height],
  );

  useEffect(() => {
    if (!jumpRequest) return;
    const target = jumpTargetRef.current;
    // Wait one commit for a newly expanded/revealed section to enter the
    // virtualized list, then let SectionList perform the scroll natively.
    const timer = setTimeout(() => {
      attemptJumpScroll();
      setJumpRequest(null);
    }, 60);
    const cleanup = setTimeout(() => {
      if (jumpTargetRef.current?.at === target?.at) jumpTargetRef.current = null;
    }, 5000);
    return () => {
      clearTimeout(timer);
      clearTimeout(cleanup);
    };
  }, [jumpRequest, attemptJumpScroll]);

  const mappedVendors = useMemo(() => {
    return sortedVendors.filter((v) => v.latitude != null && v.longitude != null);
  }, [sortedVendors]);

  // Hundreds of MarkerView children (especially each pin's text label) are one
  // of the costliest renders in the app. Keep the map responsive by rendering
  // only a bounded set of pins relevant to the current viewport; zooming or
  // panning recalculates the set after the camera settles.
  const visibleMapVendors = useMemo(() => {
    if (mappedVendors.length <= MAP_MARKER_LIMIT) return mappedVendors;
    const centerLatitude = region?.latitude ?? 33.45;
    const centerLongitude = region?.longitude ?? -112.07;
    const latRadius = Math.max((region?.latitudeDelta ?? 0.5) / 2, 0.025) * 1.35;
    const lonRadius = Math.max((region?.longitudeDelta ?? 0.5) / 2, 0.025) * 1.35;
    const inViewport = mappedVendors.filter(
      (vendor) =>
        Math.abs(vendor.latitude! - centerLatitude) <= latRadius &&
        Math.abs(vendor.longitude! - centerLongitude) <= lonRadius,
    );
    const candidates = inViewport.length > 0 ? inViewport : mappedVendors;
    const favoriteSet = new Set(favorites);
    return [...candidates]
      .sort((a, b) => {
        const priorityA = (a.boosted ? 0 : 2) + (favoriteSet.has(a.id) ? 0 : 1);
        const priorityB = (b.boosted ? 0 : 2) + (favoriteSet.has(b.id) ? 0 : 1);
        if (priorityA !== priorityB) return priorityA - priorityB;
        return (
          distanceKm(centerLatitude, centerLongitude, a.latitude!, a.longitude!) -
          distanceKm(centerLatitude, centerLongitude, b.latitude!, b.longitude!)
        );
      })
      .slice(0, MAP_MARKER_LIMIT);
  }, [mappedVendors, region, favorites]);

  const selectVendor = useCallback(
    (id: string) => {
      const vendor = vendors.find((v) => v.id === id) ?? null;
      if (vendor) {
        posthog?.capture('business_viewed', {
          vendor_id: vendor.id,
          vendor_type: vendor.vendorType ?? 'other',
        });
      }
      setSelectedVendor(vendor);
      if (vendor?.latitude != null && vendor?.longitude != null) {
        setRegion({
          latitude: vendor.latitude,
          longitude: vendor.longitude,
          latitudeDelta: 0.01,
          longitudeDelta: 0.01,
        });
      }
    },
    [vendors],
  );

  // Favorites are stored locally — no sign-in required.
  const onToggleFavorite = useCallback(
    (id: string) => {
      posthog?.capture('business_favorite_updated', {
        vendor_id: id,
        is_favorited: !isFavorite(id),
      });
      void toggleFavorite(id);
    },
    [isFavorite, toggleFavorite],
  );

  const hasActiveFilters = Boolean(
    searchTerm.trim() || cuisineFilter || cuisineGroup || categoryFilter,
  );

  function clearSearchAndFilters() {
    setSearch('');
    setSearchTerm('');
    setCuisineFilter('');
    setCuisineGroup(null);
    setCategoryFilter('');
  }


  const selectedVendorId = selectedVendor?.id ?? null;
  const mapSection = useMemo(
    () =>
      region ? (
        <View style={{ height: mapHeight, borderRadius: 16, overflow: 'hidden' }}>
          <MapView
            style={{ flex: 1, borderRadius: 16 }}
            initialRegion={region}
            region={region}
            showsUserLocation
            onRegionChangeComplete={setRegion}
          >
            {visibleMapVendors.map(
              (vendor) =>
                vendor.latitude != null &&
                vendor.longitude != null && (
                  <Marker
                    key={vendor.id}
                    coordinate={{ latitude: vendor.latitude, longitude: vendor.longitude }}
                    title={vendor.name}
                    description={vendor.discount.label}
                    showTitle={selectedVendorId === vendor.id || visibleMapVendors.length <= 12}
                    onPress={() => selectVendor(vendor.id)}
                  />
                ),
            )}
          </MapView>
        </View>
      ) : null,
    [region, mapHeight, visibleMapVendors, selectedVendorId, selectVendor],
  );

  const filtersCard = (
    <GlassCard>
      <View style={{ flexDirection: 'row', alignItems: 'stretch', gap: 8 }}>
        <View style={{ flex: 1, minWidth: 0 }}>
          <FieldInput
            placeholder={config.searchHint ?? `Search ${title.toLowerCase()}…`}
            value={search}
            onChangeText={setSearch}
            onSubmitEditing={() => setSearchTerm(search.trim())}
            returnKeyType="search"
            autoCorrect={false}
            autoCapitalize="none"
          />
        </View>
        <AppButton variant="primary" onPress={() => setSearchTerm(search.trim())}>
          Search
        </AppButton>
      </View>
      {config.cuisineFilter && cuisineGroupEntries.length > 0 ? (
        <View style={{ marginTop: 8, gap: 8 }}>
          <SimpleListPicker
            label="Cuisine Filter"
            selected={cuisineGroup ?? ''}
            entries={cuisineGroupEntries}
            onSelect={(value) => {
              setCuisineGroup(value || null);
              setCuisineFilter('');
            }}
            itemNoun="business"
            allLabel="All"
            allCount={pageVendors.length}
          />
          {cuisineGroup && !cuisineTypeOption && groupCuisines.length > 0 ? (
            <SimpleListPicker
              label={`${cuisineGroup} cuisine`}
              selected={cuisineFilter}
              entries={groupCuisines.map((c) => ({
                value: c,
                label: c.charAt(0).toUpperCase() + c.slice(1),
                count: pageVendors.filter((v) => (v.cuisine ?? '').toLowerCase() === c.toLowerCase()).length,
              }))}
              onSelect={setCuisineFilter}
              itemNoun="business"
              allLabel={`All ${cuisineGroup.toLowerCase()}`}
            />
          ) : null}
        </View>
      ) : null}
      {config.categoryDropdown && categoryEntries.length > 0 ? (
        <View style={{ marginTop: 8 }}>
          <SimpleListPicker
            label={config.categoryDropdown}
            selected={categoryFilter}
            entries={categoryEntries}
            onSelect={setCategoryFilter}
            itemNoun="business"
            allLabel={config.categoryGroups?.length ? 'All categories' : 'All'}
          />
        </View>
      ) : null}
      {config.groupByCity ? null : (
        <View style={{ marginTop: 8 }}>
          <StopPicker entries={stopEntries} onSelect={jumpToStation} label="Jump to a stop" itemNoun="business" />
        </View>
      )}
      {jumpedStation && !config.groupByCity ? (
        <View style={{ flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between', gap: 8, marginTop: 8 }}>
          <Text style={{ color: colors.muted, fontSize: 13 * effectiveScale, flex: 1 }} allowFontScaling={false}>
            Jumped to {jumpedStation}; other stops are collapsed.
          </Text>
          <AppButton
            variant="ghost"
            onPress={() => {
              setCollapsedStations(new Set());
              setJumpedStation(null);
            }}
          >
            Expand all
          </AppButton>
        </View>
      ) : null}
      <View style={{ flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between', paddingVertical: 4, marginTop: 4 }}>
        <Text style={{ color: colors.ink, fontSize: 14 * effectiveScale }} allowFontScaling={false}>
          Sort favorites first
        </Text>
        <Switch
          value={sortByFavorites}
          onValueChange={setSortByFavorites}
          trackColor={{ false: colors.border, true: colors.brand }}
          thumbColor="#fff"
          accessibilityLabel="Sort favorites first"
        />
      </View>
      <View style={{ flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between', gap: 8, marginTop: 4 }}>
        <Text style={{ color: colors.muted, fontSize: 13 * effectiveScale, flex: 1 }} allowFontScaling={false}>
          {hasActiveFilters
            ? `${filteredVendors.length} match${filteredVendors.length === 1 ? '' : 'es'} · ${pageVendors.length} total`
            : `${pageVendors.length} business${pageVendors.length === 1 ? '' : 'es'}`}
        </Text>
        {hasActiveFilters ? (
          <AppButton variant="ghost" onPress={clearSearchAndFilters}>
            Clear search & filters
          </AppButton>
        ) : null}
      </View>
    </GlassCard>
  );

  const renderRow = useCallback(
    ({ item }: { item: DirectoryRow }) => {
      if ('empty' in item) {
        return (
          <View style={{ marginBottom: 12 }}>
            <Card>
              <Text style={{ color: colors.muted, fontSize: 14 * effectiveScale }} allowFontScaling={false}>
                {config.groupByCity
                  ? `No ${title.toLowerCase()} listed in ${item.station} yet.`
                  : `No ${title.toLowerCase()} listed at this stop yet.`}
              </Text>
            </Card>
          </View>
        );
      }

      const vendor = item;
      const remaining = formatTimeRemaining(vendor.endsAt);
      const dist =
        location && vendor.latitude != null && vendor.longitude != null
          ? distanceKm(location.coords.latitude, location.coords.longitude, vendor.latitude, vendor.longitude)
          : null;
      const favorite = isFavorite(vendor.id);
      const vendorLine = findStop(vendor.station)?.line ?? null;
      return (
        <View style={{ marginBottom: 10 }}>
          <Pressable
            onPress={() => selectVendor(vendor.id)}
            accessibilityRole="button"
            accessibilityLabel={`${vendor.name}, ${vendor.discount.label}`}
            style={({ pressed }) => ({
              flexDirection: 'row',
              alignItems: 'center',
              gap: 10,
              padding: 12,
              borderRadius: 12,
              backgroundColor: pressed ? colors.brand + '12' : colors.panel,
              borderWidth: 1,
              borderColor: colors.border,
            })}
          >
            <View style={{ flex: 1 }}>
              <Text
                style={{ color: colors.ink, fontSize: 15 * effectiveScale, fontWeight: '700' }}
                allowFontScaling={false}
              >
                {vendor.boosted ? <Text style={{ color: colors.accent }}>Flash: </Text> : ''}
                {vendor.name}
              </Text>
              {vendor.address ? (
                <Text
                  style={{ color: colors.muted, fontSize: 12 * effectiveScale, marginTop: 2 }}
                  allowFontScaling={false}
                >
                  {vendor.address}
                  {vendor.city ? `, ${vendor.city}` : ''}
                </Text>
              ) : null}
              <View style={{ flexDirection: 'row', gap: 6, flexWrap: 'wrap', marginTop: 6 }}>
                <Pill tone="success">{vendor.discount.label}</Pill>
                {vendorLine ? <Pill tone="neutral">{vendorLine}</Pill> : null}
                {vendor.cuisine ? <Pill tone="neutral">{vendor.cuisine}</Pill> : null}
                {remaining ? <Pill tone="warning">{remaining}</Pill> : null}
                {dist != null ? <Pill tone="neutral">{formatDistance(dist)}</Pill> : null}
              </View>
            </View>
            <Pressable
              onPress={() => onToggleFavorite(vendor.id)}
              accessibilityLabel={favorite ? 'Remove from favorites' : 'Add to favorites'}
              style={{ padding: 8 }}
            >
              <Text style={{ fontSize: 24 * effectiveScale, color: favorite ? colors.accent : colors.subtle }} allowFontScaling={false}>
                {favorite ? '♥' : '♡'}
              </Text>
            </Pressable>
          </Pressable>
        </View>
      );
    },
    [colors, config.groupByCity, effectiveScale, isFavorite, location, onToggleFavorite, selectVendor, title],
  );

  const renderSectionHeader = useCallback(
    ({ section }: { section: DirectorySection }) => (
      <View style={{ marginTop: 10, marginBottom: 8 }}>
        <SectionTitle
          title={section.station}
          subtitle={`${section.stationLine ? `${section.stationLine} · ` : ''}${section.items.length} business${section.items.length === 1 ? '' : 'es'}`}
          onPress={section.items.length > 0 ? () => toggleStation(section.station) : undefined}
          right={
            section.items.length > 0 ? (
              <Text style={{ color: colors.muted, fontSize: 18 * effectiveScale }} allowFontScaling={false}>
                {section.collapsed ? '▶' : '▼'}
              </Text>
            ) : undefined
          }
        />
      </View>
    ),
    [colors.muted, effectiveScale, toggleStation],
  );

  const renderSectionFooter = useCallback(
    ({ section }: { section: DirectorySection }) => {
      const shownCount = section.data.filter((row) => !('empty' in row)).length;
      if (section.collapsed || section.items.length <= shownCount) return null;
      return (
        <View style={{ marginBottom: 12 }}>
          <AppButton
            variant="secondary"
            onPress={() =>
              setShownByGroup((prev) => ({
                ...prev,
                [section.station]: (prev[section.station] ?? PAGE_SIZE) + PAGE_SIZE,
              }))
            }
            accessibilityLabel={`Show more ${title.toLowerCase()} at ${section.station}`}
          >
            Show more ({section.items.length - shownCount} remaining)
          </AppButton>
        </View>
      );
    },
    [title],
  );

  const listHeader = (
    <View style={{ gap: 18, paddingBottom: 2 }}>
      <BrandHeader subtitle={`${title} · ${subtitle}`} />
      {adSlot ? <AdBanner slot={adSlot} /> : null}
      {mapSection}
      {filtersCard}
      {loading ? <Spinner /> : null}
      {error ? <Banner tone="error">{error}</Banner> : null}
      {!loading && pageVendors.length === 0 ? <Banner tone="info">No businesses listed yet.</Banner> : null}
      {!loading && filteredVendors.length === 0 && pageVendors.length > 0 ? (
        <Card>
          <Banner tone="info">
            {searchTerm.trim()
              ? `No results for “${searchTerm.trim()}”. Try a different name, cuisine, or neighborhood.`
              : 'No businesses match your filters.'}
          </Banner>
          {hasActiveFilters ? (
            <AppButton variant="secondary" onPress={clearSearchAndFilters} style={{ marginTop: 10 }}>
              Clear search & filters
            </AppButton>
          ) : null}
        </Card>
      ) : null}
    </View>
  );

  return (
    <Screen>
      <SectionList
        ref={listRef}
        style={{ flex: 1 }}
        sections={listSections}
        keyExtractor={(item) => item.id}
        renderItem={renderRow}
        renderSectionHeader={renderSectionHeader}
        renderSectionFooter={renderSectionFooter}
        stickySectionHeadersEnabled={false}
        initialNumToRender={12}
        maxToRenderPerBatch={12}
        windowSize={7}
        updateCellsBatchingPeriod={30}
        removeClippedSubviews={Platform.OS !== 'web'}
        contentContainerStyle={{ paddingBottom: 32, paddingTop: 4 }}
        refreshControl={<RefreshControl refreshing={refreshing} onRefresh={() => void onRefresh()} />}
        ListHeaderComponent={listHeader}
        onScroll={(e) => {
          scrollYRef.current = e.nativeEvent.contentOffset.y;
          setShowScrollTop(e.nativeEvent.contentOffset.y > 400);
        }}
        onScrollToIndexFailed={handleScrollToIndexFailed}
        scrollEventThrottle={200}
      />
      <ScrollToTopButton visible={showScrollTop} onPress={() => listRef.current?.getScrollResponder()?.scrollTo({ y: 0, animated: true })} />
      <BusinessModal vendor={selectedVendor} onClose={() => setSelectedVendor(null)} />
    </Screen>
  );
}
