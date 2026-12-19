import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { Linking, Modal, Platform, Pressable, RefreshControl, ScrollView, Text, View, useWindowDimensions } from 'react-native';
import { useFocusEffect, useLocalSearchParams } from 'expo-router';
import { AppButton, Banner, BrandHeader, Card, FieldInput, Pill, Screen, SectionTitle, Spinner } from '@/components/Ui';
import { clearVersionCache, listApartments } from '@/lib/api';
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

export function ListingDirectory({ kind }: { kind: 'apartment' | 'hotel' }) {
  const colors = useThemeColors();
  const { effectiveScale } = useDynamicType();
  const { width } = useWindowDimensions();
  const mapHeight = Math.min(300, Math.max(180, width * 0.5));
  const searchParams = useLocalSearchParams<{ q?: string }>();
  const [apartments, setApartments] = useState<ApartmentRecord[]>([]);
  const [loading, setLoading] = useState(true);
  const [refreshing, setRefreshing] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [region, setRegion] = useState<Region | null>(null);
  const [selectedId, setSelectedId] = useState<string | null>(null);
  const [search, setSearch] = useState('');
  // Applied term — only updates when the user submits the search.
  const [searchTerm, setSearchTerm] = useState('');
  // Stops jumped to that have no listings — rendered as empty sections.
  const [revealedStops, setRevealedStops] = useState<Set<string>>(new Set());
  const scrollRef = useRef<ScrollView>(null);
  const stationOffsets = useRef<Map<string, number>>(new Map());
  const jumpIntervalRef = useRef<ReturnType<typeof setInterval> | null>(null);
  const pendingJumpStation = useRef<string | null>(null);
  const [showScrollTop, setShowScrollTop] = useState(false);

  const nounPlural = kind === 'hotel' ? 'hotels' : 'apartments';

  const load = useCallback(async () => {
    setError(null);
    try {
      const data = await listApartments();
      const filteredByKind = data.filter((a) => a.listingType === kind);
      setApartments(filteredByKind);
      setRegion((prev) => prev ?? initialRegion(filteredByKind));
    } catch (err) {
      setError(err instanceof Error ? err.message : `Unable to load ${nounPlural}`);
    }
  }, [kind, nounPlural]);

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
    if (jumpIntervalRef.current) {
      clearInterval(jumpIntervalRef.current);
    }
    pendingJumpStation.current = station;
    let attempts = 0;
    const id = setInterval(() => {
      attempts++;
      const offset = stationOffsets.current.get(station);
      if (offset != null) {
        clearInterval(id);
        jumpIntervalRef.current = null;
        pendingJumpStation.current = null;
        scrollRef.current?.scrollTo({ y: Math.max(offset - 8, 0), animated: false });
      } else if (attempts >= 40) {
        clearInterval(id);
        jumpIntervalRef.current = null;
      }
    }, 75);
    jumpIntervalRef.current = id;
  }, []);

  useEffect(() => {
    return () => {
      if (jumpIntervalRef.current) {
        clearInterval(jumpIntervalRef.current);
      }
    };
  }, []);

  const mapped = useMemo(() => filtered.filter((a) => a.latitude != null && a.longitude != null), [filtered]);

  const selected = useMemo(() => apartments.find((a) => a.id === selectedId) ?? null, [apartments, selectedId]);

  function selectApartment(id: string) {
    const apt = apartments.find((a) => a.id === id);
    setSelectedId(id);
    if (apt?.latitude != null && apt?.longitude != null) {
      setRegion({ latitude: apt.latitude, longitude: apt.longitude, latitudeDelta: 0.01, longitudeDelta: 0.01 });
    }
  }

  return (
    <Screen>
      <ScrollView
        ref={scrollRef}
        contentContainerStyle={{ gap: 18, paddingBottom: 32, paddingTop: 4 }}
        refreshControl={<RefreshControl refreshing={refreshing} onRefresh={() => void onRefresh()} />}
        onScroll={(e) => setShowScrollTop(e.nativeEvent.contentOffset.y > 400)}
        scrollEventThrottle={200}
        onContentSizeChange={() => {
          const target = pendingJumpStation.current;
          if (target) {
            const offset = stationOffsets.current.get(target);
            if (offset != null) {
              pendingJumpStation.current = null;
              scrollRef.current?.scrollTo({ y: Math.max(offset - 8, 0), animated: false });
            }
          }
        }}
      >
        <BrandHeader subtitle={`${kind === 'hotel' ? 'Hotels' : 'Apartments'} within 1/2 mile of the light rail`} />

        {region ? (
          <View style={{ height: mapHeight, borderRadius: 16, overflow: 'hidden' }}>
            <MapView
              style={{ flex: 1, borderRadius: 16 }}
              initialRegion={region}
              region={region}
              showsUserLocation
              onRegionChangeComplete={setRegion}
            >
              {mapped.map(
                (apt) =>
                  apt.latitude != null &&
                  apt.longitude != null && (
                    <Marker
                      key={apt.id}
                      coordinate={{ latitude: apt.latitude, longitude: apt.longitude }}
                      title={apt.name}
                      onPress={() => selectApartment(apt.id)}
                    />
                  ),
              )}
            </MapView>
          </View>
        ) : null}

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
                onChangeText={(text) => {
                  setSearch(text);
                  setSearchTerm(text);
                }}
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
        </Card>

        {Array.from(grouped.entries()).map(([station, items]) => (
          <View
            key={station}
            onLayout={(event) => stationOffsets.current.set(station, event.nativeEvent.layout.y)}
          >
            <SectionTitle title={station} subtitle={`${items.length} listing${items.length === 1 ? '' : 's'}`} />
            {items.length === 0 ? (
              <Card>
                <Text style={{ color: colors.muted, fontSize: 14 * effectiveScale }} allowFontScaling={false}>
                  {`No ${nounPlural} listed at this stop yet.`}
                </Text>
              </Card>
            ) : (
            <Card>
              <View style={{ gap: 10 }}>
                {items.map((apt) => {
                  const active = apt.id === selectedId;
                  return (
                    <Pressable
                      key={apt.id}
                      onPress={() => selectApartment(apt.id)}
                      accessibilityRole="button"
                      accessibilityState={{ selected: active }}
                      style={{
                        padding: 12,
                        borderRadius: 12,
                        borderWidth: 1,
                        borderColor: active ? colors.brand : colors.border,
                        backgroundColor: active ? colors.brand + '12' : colors.panel,
                      }}
                    >
                      <View style={{ flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between' }}>
                        <Text style={{ fontWeight: '700', color: colors.ink, fontSize: 15 * effectiveScale }} allowFontScaling={false}>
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
                })}
              </View>
            </Card>
            )}
          </View>
        ))}

      </ScrollView>
      <ScrollToTopButton visible={showScrollTop} onPress={() => scrollRef.current?.scrollTo({ y: 0, animated: true })} />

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
                    onPress={() => void Linking.openURL(normalizeWebsite(selected.website!))}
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
                        void Linking.openURL(
                          Platform.select({
                            ios: `maps:?q=${encodeURIComponent([selected.address, selected.city].filter(Boolean).join(', '))}`,
                            android: `geo:0,0?q=${encodeURIComponent([selected.address, selected.city].filter(Boolean).join(', '))}`,
                            default: `https://www.google.com/maps/search/?api=1&query=${encodeURIComponent([selected.address, selected.city].filter(Boolean).join(', '))}`,
                          }) ?? '',
                        )
                      }
                    >
                      Get directions
                    </AppButton>
                  ) : null}
                  {selected.website ? (
                    <AppButton variant="secondary" onPress={() => void Linking.openURL(normalizeWebsite(selected.website!))}>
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
