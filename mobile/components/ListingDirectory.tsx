import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { Linking, Modal, Platform, Pressable, RefreshControl, SectionList, Text, View, useWindowDimensions } from 'react-native';
import { useFocusEffect, useLocalSearchParams } from 'expo-router';
import { AppButton, Banner, BrandHeader, Card, FieldInput, Pill, Screen, SectionTitle, Spinner } from '@/components/Ui';
import { clearVersionCache, listApartments, subscribeAppState } from '@/lib/api';
import { openDirections, openExternal } from '@/lib/links';
import { useThemeColors } from '@/lib/useThemeColors';
import { useDynamicType } from '@/lib/dynamicType';
import MapView, { Marker, type Region } from '@/components/MapView';
import { StopPicker } from '@/components/StopPicker';
import { ScrollToTopButton } from '@/components/ScrollToTopButton';
import { compareStops, findStop, getStops } from '@/lib/stops';
import { searchScore } from '@/lib/search';
import type { ApartmentRecord } from '@/lib/types';

function normalizeWebsite(url: string): string {
  const trimmed = url.trim();
  return /^https?:\/\//i.test(trimmed) ? trimmed : `https://${trimmed}`;
}

function formatPhoneForDisplay(phone: string): string {
  const digits = phone.replace(/\D/g, '');
  if (digits.length === 10) return `(${digits.slice(0, 3)}) ${digits.slice(3, 6)}-${digits.slice(6)}`;
  return phone;
}

function initialRegion(apartments: ApartmentRecord[]): Region {
  const withCoords = apartments.filter((a) => a.latitude != null && a.longitude != null);
  if (withCoords.length === 0) {
    return { latitude: 33.45, longitude: -112.07, latitudeDelta: 0.5, longitudeDelta: 0.5 };
  }
  const first = withCoords[0];
  return { latitude: first.latitude!, longitude: first.longitude!, latitudeDelta: 0.2, longitudeDelta: 0.2 };
}

type ListingRow = ApartmentRecord | { id: string; empty: true };
type ListingSection = {
  station: string;
  items: ApartmentRecord[];
  collapsed: boolean;
  data: ListingRow[];
};

export function ListingDirectory({ kind }: { kind: 'apartment' | 'hotel' }) {
  const colors = useThemeColors();
  const { effectiveScale } = useDynamicType();
  const { width, height } = useWindowDimensions();
  const mapHeight = Math.min(300, Math.max(180, width * 0.5));
  const searchParams = useLocalSearchParams<{ q?: string }>();
  const [apartments, setApartments] = useState<ApartmentRecord[]>([]);
  const [loading, setLoading] = useState(true);
  const [refreshing, setRefreshing] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [region, setRegion] = useState<Region | null>(null);
  const [selectedId, setSelectedId] = useState<string | null>(null);
  const [search, setSearch] = useState('');
  // Applied term — debounced while typing so filtering stays off the keypress path.
  const [searchTerm, setSearchTerm] = useState('');
  // Stops jumped to that have no listings — rendered as empty sections.
  const [revealedStops, setRevealedStops] = useState<Set<string>>(new Set());
  const [collapsedStations, setCollapsedStations] = useState<Set<string>>(new Set());
  const [jumpedStation, setJumpedStation] = useState<string | null>(null);
  const listRef = useRef<SectionList<ListingRow, ListingSection>>(null);
  const jumpTargetRef = useRef<{ station: string; at: number; attempts: number } | null>(null);
  const listSectionsRef = useRef<ListingSection[]>([]);
  const scrollYRef = useRef(0);
  const [jumpRequest, setJumpRequest] = useState<{ station: string; at: number } | null>(null);
  const [showScrollTop, setShowScrollTop] = useState(false);

  const nounPlural = kind === 'hotel' ? 'hotels' : 'apartments';

  const applyListingData = useCallback((data: ApartmentRecord[]) => {
    const filteredByKind = data.filter((a) => a.listingType === kind);
    setApartments(filteredByKind);
    setRegion((prev) => prev ?? initialRegion(filteredByKind));
  }, [kind]);

  const load = useCallback(async () => {
    setError(null);
    try {
      applyListingData(await listApartments());
    } catch (err) {
      setError(err instanceof Error ? err.message : `Unable to load ${nounPlural}`);
    }
  }, [applyListingData, nounPlural]);

  useEffect(() => subscribeAppState((state) => applyListingData(state.apartments)), [applyListingData]);

  useFocusEffect(
    useCallback(() => {
      let active = true;
      setLoading(true);
      void load().finally(() => {
        if (active) setLoading(false);
      });
      return () => {
        active = false;
      };
    }, [load]),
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
    const id = setTimeout(() => setSearchTerm(search.trim()), 160);
    return () => clearTimeout(id);
  }, [search]);

  async function onRefresh() {
    setRefreshing(true);
    clearVersionCache();
    await load();
    setRefreshing(false);
  }

  const filtered = useMemo(() => {
    const term = searchTerm.trim();
    if (!term) return apartments;
    const scored = new Map<string, number>();
    const list = apartments.filter((a) => {
      const s = searchScore([a.name, a.station, a.address, a.city, a.section], term);
      if (s == null) return false;
      scored.set(a.id, s);
      return true;
    });
    return list.sort((a, b) => scored.get(a.id)! - scored.get(b.id)!);
  }, [apartments, searchTerm]);

  const grouped = useMemo(() => {
    const groups = new Map<string, ApartmentRecord[]>();
    for (const a of filtered) {
      const key = a.station?.trim() || a.section?.trim() || 'Other';
      if (!groups.has(key)) groups.set(key, []);
      groups.get(key)!.push(a);
    }
    for (const arr of groups.values()) {
      arr.sort((a, b) => {
        const ad = a.distanceMiles ?? Infinity;
        const bd = b.distanceMiles ?? Infinity;
        if (ad !== bd) return ad - bd;
        return a.name.localeCompare(b.name);
      });
    }
    // Empty sections for stops the user jumped to with no listings.
    for (const stop of revealedStops) {
      if (!groups.has(stop)) groups.set(stop, []);
    }
    return new Map([...groups.entries()].sort((a, b) => compareStops(a[0], b[0])));
  }, [filtered, revealedStops]);

  const listSections = useMemo<ListingSection[]>(
    () =>
      Array.from(grouped.entries()).map(([station, items]) => {
        const collapsed = collapsedStations.has(station);
        return {
          station,
          items,
          collapsed,
          data: items.length === 0 ? [{ id: `empty-${station}`, empty: true as const }] : collapsed ? [] : items,
        };
      }),
    [grouped, collapsedStations],
  );

  useEffect(() => {
    listSectionsRef.current = listSections;
  }, [listSections]);

  const stopEntries = useMemo(() => {
    const counts = new Map<string, number>();
    for (const a of apartments) {
      const station = a.station?.trim() ?? '';
      if (station) counts.set(station, (counts.get(station) ?? 0) + 1);
    }
    const knownStops = getStops();
    const entries = knownStops.map((stop) => ({
      stop: stop.name,
      count: counts.get(stop.name) ?? 0,
      city: stop.city,
    }));
    // Include stops that have listings but aren't in the canonical stops list.
    for (const [name, count] of counts) {
      if (!knownStops.some((s) => s.name === name)) {
        entries.push({ stop: name, count, city: null });
      }
    }
    return entries;
  }, [apartments]);

  const jumpToStation = useCallback((station: string) => {
    // Keep the destination expanded and collapse the rest so far jumps do not
    // have to measure every listing row first. Rail-stop order is unchanged.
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
    // Reveal an empty section for stops with no listings so the jump always
    // lands on real content.
    setRevealedStops((prev) => {
      if (prev.has(station)) return prev;
      const next = new Set(prev);
      next.add(station);
      return next;
    });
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
      // Use the live average-height estimate, but always make forward progress
      // too; early averages can underestimate long virtualized lists.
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
    // Wait one commit for a newly revealed empty section to enter the list.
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

  const mapped = useMemo(() => filtered.filter((a) => a.latitude != null && a.longitude != null), [filtered]);

  // Keep native marker count bounded; every marker otherwise creates multiple
  // native/text views before the list beneath it can become interactive.
  const visibleMapListings = useMemo(() => {
    if (mapped.length <= 80) return mapped;
    const centerLatitude = region?.latitude ?? 33.45;
    const centerLongitude = region?.longitude ?? -112.07;
    const latRadius = Math.max((region?.latitudeDelta ?? 0.5) / 2, 0.025) * 1.35;
    const lonRadius = Math.max((region?.longitudeDelta ?? 0.5) / 2, 0.025) * 1.35;
    const inViewport = mapped.filter(
      (apt) =>
        Math.abs(apt.latitude! - centerLatitude) <= latRadius &&
        Math.abs(apt.longitude! - centerLongitude) <= lonRadius,
    );
    const candidates = inViewport.length > 0 ? inViewport : mapped;
    return [...candidates]
      .sort(
        (a, b) =>
          ((a.latitude! - centerLatitude) ** 2 + (a.longitude! - centerLongitude) ** 2) -
          ((b.latitude! - centerLatitude) ** 2 + (b.longitude! - centerLongitude) ** 2),
      )
      .slice(0, 80);
  }, [mapped, region]);

  const selected = useMemo(() => apartments.find((a) => a.id === selectedId) ?? null, [apartments, selectedId]);

  const selectApartment = useCallback(
    (id: string) => {
      const apt = apartments.find((a) => a.id === id);
      setSelectedId(id);
      if (apt?.latitude != null && apt?.longitude != null) {
        setRegion({ latitude: apt.latitude, longitude: apt.longitude, latitudeDelta: 0.01, longitudeDelta: 0.01 });
      }
    },
    [apartments],
  );

  const renderRow = useCallback(
    ({ item }: { item: ListingRow }) => {
      if ('empty' in item) {
        return (
          <View style={{ marginBottom: 12 }}>
            <Card>
              <Text style={{ color: colors.muted, fontSize: 14 * effectiveScale }} allowFontScaling={false}>
                {`No ${nounPlural} listed at this stop yet.`}
              </Text>
            </Card>
          </View>
        );
      }

      const apt = item;
      const active = apt.id === selectedId;
      return (
        <Pressable
          onPress={() => selectApartment(apt.id)}
          accessibilityRole="button"
          accessibilityState={{ selected: active }}
          style={{
            marginBottom: 10,
            padding: 12,
            borderRadius: 12,
            borderWidth: 1,
            borderColor: active ? colors.brand : colors.border,
            backgroundColor: active ? colors.brand + '12' : colors.panel,
          }}
        >
          <View style={{ flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between' }}>
            <Text style={{ fontWeight: '700', color: colors.ink, fontSize: 15 * effectiveScale, flex: 1 }} allowFontScaling={false}>
              {apt.name}
            </Text>
            {active ? <Pill tone="success">On map</Pill> : null}
          </View>
          {apt.distanceMiles != null ? (
            apt.distanceMiles > 0.5 ? (
              <View style={{ marginTop: 4, alignSelf: 'flex-start' }}>
                <Pill tone="warning">{`${apt.distanceMiles.toFixed(2)} miles from rail`}</Pill>
              </View>
            ) : (
              <Text style={{ color: colors.muted, fontSize: 12 * effectiveScale, marginTop: 2 }} allowFontScaling={false}>
                {apt.distanceMiles.toFixed(2)} miles from rail
              </Text>
            )
          ) : null}
          {apt.address ? (
            <Text style={{ color: colors.muted, fontSize: 13 * effectiveScale, marginTop: 2 }} allowFontScaling={false}>
              {[apt.address, apt.city].filter(Boolean).join(', ')}
            </Text>
          ) : null}
          <View style={{ flexDirection: 'row', gap: 8, flexWrap: 'wrap', marginTop: 8 }}>
            {apt.address ? (
              <Pill tone="neutral">Directions</Pill>
            ) : null}
            {apt.website ? (
              <Pill tone="neutral">Website</Pill>
            ) : null}
          </View>
        </Pressable>
      );
    },
    [colors, effectiveScale, nounPlural, selectApartment, selectedId],
  );

  const toggleStation = useCallback((station: string) => {
    setCollapsedStations((prev) => {
      const next = new Set(prev);
      if (next.has(station)) next.delete(station);
      else next.add(station);
      return next;
    });
  }, []);

  const renderSectionHeader = useCallback(
    ({ section }: { section: ListingSection }) => (
      <View style={{ marginTop: 18, marginBottom: 10 }}>
        <SectionTitle
          title={section.station}
          subtitle={`${section.items.length} listing${section.items.length === 1 ? '' : 's'}`}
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
            {visibleMapListings.map(
              (apt) =>
                apt.latitude != null &&
                apt.longitude != null && (
                  <Marker
                    key={apt.id}
                    coordinate={{ latitude: apt.latitude, longitude: apt.longitude }}
                    title={apt.name}
                    showTitle={selectedId === apt.id || visibleMapListings.length <= 12}
                    onPress={() => selectApartment(apt.id)}
                  />
                ),
            )}
          </MapView>
        </View>
      ) : null,
    [region, mapHeight, visibleMapListings, selectedId, selectApartment],
  );

  const listHeader = (
    <View style={{ gap: 18 }}>
      <BrandHeader subtitle={`${kind === 'hotel' ? 'Hotels' : 'Apartments'} within 1/2 mile of the light rail`} />

      {mapSection}

      {loading ? <Spinner /> : null}
      {error ? <Banner tone="error">{error}</Banner> : null}
      {!loading && apartments.length === 0 ? <Banner tone="info">{`No ${nounPlural} listed yet.`}</Banner> : null}

      <Card>
        <SectionTitle title="Find a place" subtitle="Search by name, stop, or address" />
        <View style={{ flexDirection: 'row', alignItems: 'stretch', gap: 8 }}>
          <View style={{ flex: 1, minWidth: 0 }}>
            <FieldInput
              placeholder="Search…"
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
        <StopPicker entries={stopEntries} onSelect={jumpToStation} label="Jump to a stop" itemNoun="listing" />
        {jumpedStation ? (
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
      </Card>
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
        stickySectionHeadersEnabled={false}
        initialNumToRender={10}
        maxToRenderPerBatch={10}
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

      {/* Tappable listing detail modal — replaces the old bottom-of-list
          details card so users don't have to hunt for it. */}
      <Modal
        visible={selected != null}
        transparent
        animationType="slide"
        onRequestClose={() => setSelectedId(null)}
      >
        <Pressable
          onPress={() => setSelectedId(null)}
          accessibilityLabel="Close details"
          style={{ flex: 1, backgroundColor: '#0b1a2c99', justifyContent: 'flex-end' }}
        >
          {selected ? (
            <Pressable onPress={() => undefined} style={{ borderTopLeftRadius: 24, borderTopRightRadius: 24, overflow: 'hidden' }}>
              <View style={{ backgroundColor: colors.panel, padding: 20, paddingBottom: 32, gap: 10, borderTopWidth: 1, borderColor: colors.border }}>
                <View style={{ flexDirection: 'row', alignItems: 'flex-start', justifyContent: 'space-between', gap: 12 }}>
                  <View style={{ flex: 1 }}>
                    <Text style={{ color: colors.ink, fontSize: 20 * effectiveScale, fontWeight: '800' }} allowFontScaling={false}>
                      {selected.name}
                    </Text>
                    {selected.station || selected.section ? (
                      <Text style={{ color: colors.muted, fontSize: 14 * effectiveScale, marginTop: 2 }} allowFontScaling={false}>
                        {selected.station ?? selected.section}
                      </Text>
                    ) : null}
                  </View>
                  <Pressable
                    onPress={() => setSelectedId(null)}
                    accessibilityRole="button"
                    accessibilityLabel="Close"
                    hitSlop={10}
                    style={{ padding: 4 }}
                  >
                    <Text style={{ color: colors.muted, fontSize: 22 * effectiveScale, fontWeight: '600' }} allowFontScaling={false}>✕</Text>
                  </Pressable>
                </View>

                {selected.distanceMiles != null ? (
                  selected.distanceMiles > 0.5 ? (
                    <View style={{ alignSelf: 'flex-start' }}>
                      <Pill tone="warning">{`${selected.distanceMiles.toFixed(2)} miles from the light rail`}</Pill>
                    </View>
                  ) : (
                    <Text style={{ color: colors.muted, fontSize: 14 * effectiveScale }} allowFontScaling={false}>
                      {selected.distanceMiles.toFixed(2)} miles from the light rail
                    </Text>
                  )
                ) : null}
                {selected.address ? (
                  <Text style={{ color: colors.muted, fontSize: 14 * effectiveScale }} allowFontScaling={false}>
                    {[selected.address, selected.city].filter(Boolean).join(', ')}
                  </Text>
                ) : null}
                {selected.phone ? (
                  <Text
                    onPress={() => void Linking.openURL(`tel:${selected.phone!.replace(/[^\d+]/g, '')}`)}
                    accessibilityRole="link"
                    accessibilityLabel={`Call ${selected.name}`}
                    accessibilityHint="Opens your phone app"
                    style={{ color: colors.brand, fontSize: 14 * effectiveScale, fontWeight: '600', textDecorationLine: 'underline' }}
                    allowFontScaling={false}
                  >
                    📞 {formatPhoneForDisplay(selected.phone)}
                  </Text>
                ) : null}
                {selected.website ? (
                  <Text
                    onPress={() => openExternal(normalizeWebsite(selected.website!), selected.name)}
                    accessibilityRole="link"
                    accessibilityLabel={`Open ${selected.name} website`}
                    style={{ color: colors.brand, fontSize: 14 * effectiveScale, fontWeight: '600', textDecorationLine: 'underline' }}
                    allowFontScaling={false}
                  >
                    🌐 {selected.website.replace(/^https?:\/\//i, '')}
                  </Text>
                ) : null}
                <View style={{ flexDirection: 'row', gap: 8, flexWrap: 'wrap', marginTop: 4 }}>
                  {selected.address ? (
                    <AppButton
                      variant="secondary"
                      onPress={() =>
                        openDirections([selected.address, selected.city].filter(Boolean).join(', '))
                      }
                    >
                      Get directions
                    </AppButton>
                  ) : null}
                  {selected.website ? (
                    <AppButton variant="secondary" onPress={() => openExternal(normalizeWebsite(selected.website!), selected.name)}>
                      Visit website
                    </AppButton>
                  ) : null}
                  {selected.phone ? (
                    <AppButton variant="secondary" onPress={() => void Linking.openURL(`tel:${selected.phone!.replace(/[^\d+]/g, '')}`)}>
                      Call
                    </AppButton>
                  ) : null}
                </View>
              </View>
            </Pressable>
          ) : null}
        </Pressable>
      </Modal>
    </Screen>
  );
}
