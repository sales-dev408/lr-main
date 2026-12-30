import { useCallback, useEffect, useMemo, useState } from 'react';
import { Pressable, ScrollView, Text, View } from 'react-native';
import { useFocusEffect, useLocalSearchParams, useRouter } from 'expo-router';
import { AppButton, Banner, BrandHeader, Card, FieldInput, Pill, Screen, SectionTitle, Spinner } from '@/components/Ui';
import { BusinessModal } from '@/components/BusinessModal';
import { getAppState, subscribeAppState } from '@/lib/api';
import { searchScore } from '@/lib/search';
import { useThemeColors } from '@/lib/useThemeColors';
import { useDynamicType } from '@/lib/dynamicType';
import type { AppState, ApartmentRecord, ContentBlock, RealEstateRecord, RssEvent, StopRecord, VendorListItem } from '@/lib/types';
import { PHOENIX_TIME_ZONE, parseEventDate } from '@/lib/eventDates';

type SearchRow =
  | { kind: 'vendor'; item: VendorListItem; score: number }
  | { kind: 'event'; item: RssEvent; score: number }
  | { kind: 'stay'; item: ApartmentRecord; score: number }
  | { kind: 'realEstate'; item: RealEstateRecord; score: number }
  | { kind: 'article'; item: ContentBlock; score: number }
  | { kind: 'stop'; item: StopRecord; score: number };

type SearchKind = SearchRow['kind'];
type FilterKind = 'all' | SearchKind;

const SECTIONS: { key: SearchKind; title: string; emptyLabel: string }[] = [
  { key: 'vendor', title: 'Businesses & deals', emptyLabel: 'businesses' },
  { key: 'event', title: 'Events', emptyLabel: 'events' },
  { key: 'stay', title: 'Hotels & apartments', emptyLabel: 'places to stay' },
  { key: 'realEstate', title: 'Real estate', emptyLabel: 'real estate listings' },
  { key: 'article', title: 'Articles & guides', emptyLabel: 'articles' },
  { key: 'stop', title: 'Rail stops', emptyLabel: 'rail stops' },
];

const FILTER_LABELS: Record<FilterKind, string> = {
  all: 'All',
  vendor: 'Deals',
  event: 'Events',
  stay: 'Stays',
  realEstate: 'Real Estate',
  article: 'Articles',
  stop: 'Stops',
};

const POPULAR_SEARCHES = ['pizza', 'coffee', 'boutique', 'suns', 'hotel', 'free', 'downtown phoenix'];

function scoreItems<T>(items: T[], fields: (item: T) => (string | null | undefined)[], term: string): { item: T; score: number }[] {
  return items
    .map((item) => ({ item, score: searchScore(fields(item), term) }))
    .filter((row): row is { item: T; score: number } => row.score !== null)
    .sort((a, b) => a.score - b.score);
}

function excerpt(value: string | null | undefined, max = 120): string {
  const clean = (value ?? '').replace(/\s+/g, ' ').trim();
  return clean.length > max ? `${clean.slice(0, max).trimEnd()}…` : clean;
}

function formatEventDate(value: string | null | undefined): string | null {
  if (!value) return null;
  const date = parseEventDate(value);
  if (Number.isNaN(date.getTime())) return value;
  return date.toLocaleDateString([], { timeZone: PHOENIX_TIME_ZONE, month: 'short', day: 'numeric' });
}

function joinParts(parts: (string | null | undefined)[]): string {
  return parts.filter((part): part is string => Boolean(part?.trim())).join(' • ');
}

export default function UniversalSearchScreen() {
  const colors = useThemeColors();
  const { effectiveScale } = useDynamicType();
  const router = useRouter();
  const params = useLocalSearchParams<{ q?: string }>();
  const initialQuery = typeof params.q === 'string' ? params.q : '';
  const [query, setQuery] = useState(initialQuery);
  const [term, setTerm] = useState(initialQuery);
  const [filter, setFilter] = useState<FilterKind>('all');
  const [state, setState] = useState<AppState | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [selectedVendor, setSelectedVendor] = useState<VendorListItem | null>(null);

  // Sync the ?q= deep-link param into the search box by adjusting state during
  // render — React's recommended alternative to syncing in an effect.
  const [lastQueryParam, setLastQueryParam] = useState<string | undefined>(undefined);
  if (typeof params.q === 'string' && params.q !== lastQueryParam) {
    setLastQueryParam(params.q);
    setQuery(params.q);
    setTerm(params.q);
  }

  useEffect(() => {
    const id = setTimeout(() => setTerm(query.trim()), 120);
    return () => clearTimeout(id);
  }, [query]);

  useEffect(() => subscribeAppState((next) => {
    setState(next);
    setError(null);
  }), []);

  useFocusEffect(
    useCallback(() => {
      let active = true;
      setLoading(true);
      void getAppState()
        .then((next) => {
          if (!active) return;
          setState(next);
          setError(next ? null : 'Unable to load the app directory');
        })
        .catch((err) => {
          if (active) setError(err instanceof Error ? err.message : 'Unable to load the app directory');
        })
        .finally(() => {
          if (active) setLoading(false);
        });
      return () => {
        active = false;
      };
    }, []),
  );

  const rows = useMemo<SearchRow[]>(() => {
    if (!state || term.trim().length < 2) return [];
    const searchTerm = term.trim();
    return [
      ...scoreItems(
        state.vendors,
        (v) => [v.name, v.cuisine, v.category, v.station, v.address, v.city, v.discount.label, v.discount.description],
        searchTerm,
      ).map((row): SearchRow => ({ kind: 'vendor', ...row })),
      ...scoreItems(
        state.events,
        (e) => [e.title, e.description, e.city, e.sport, e.eventType, e.sourceName],
        searchTerm,
      ).map((row): SearchRow => ({ kind: 'event', ...row })),
      ...scoreItems(
        state.apartments,
        (a) => [a.name, a.listingType, a.station, a.address, a.city, a.section],
        searchTerm,
      ).map((row): SearchRow => ({ kind: 'stay', ...row })),
      ...scoreItems(
        state.realEstate,
        (r) => [r.title, r.description, r.propertyType, r.station, r.address, r.city],
        searchTerm,
      ).map((row): SearchRow => ({ kind: 'realEstate', ...row })),
      ...scoreItems(
        state.content,
        (c) => [c.title, c.body],
        searchTerm,
      ).map((row): SearchRow => ({ kind: 'article', ...row })),
      ...scoreItems(
        state.stops,
        (s) => [s.name, s.city, s.line],
        searchTerm,
      ).map((row): SearchRow => ({ kind: 'stop', ...row })),
    ];
  }, [state, term]);

  const counts = useMemo(() => {
    const next = Object.fromEntries(SECTIONS.map((section) => [section.key, 0])) as Record<SearchKind, number>;
    for (const row of rows) next[row.kind] += 1;
    return next;
  }, [rows]);

  function rowsFor(kind: SearchKind): SearchRow[] {
    return rows.filter((row) => row.kind === kind).slice(0, 10);
  }

  function openRow(row: SearchRow) {
    const q = encodeURIComponent(term);
    switch (row.kind) {
      case 'vendor':
        setSelectedVendor(row.item);
        break;
      case 'event':
        router.push(`/events?q=${q}` as never);
        break;
      case 'stay':
        router.push(`${row.item.listingType === 'hotel' ? '/hotels' : '/apartments'}?q=${q}` as never);
        break;
      case 'realEstate':
        router.push(`/real-estate?q=${q}` as never);
        break;
      case 'article':
        router.push({ pathname: '/article', params: { id: row.item.id } });
        break;
      case 'stop':
        router.push(`/restaurants?q=${encodeURIComponent(row.item.name)}` as never);
        break;
    }
  }

  function rowContent(row: SearchRow): { title: string; subtitle: string; meta: string[] } {
    switch (row.kind) {
      case 'vendor':
        return {
          title: row.item.name,
          subtitle: joinParts([row.item.category, row.item.station, row.item.city]),
          meta: [row.item.discount.label, row.item.vendorType ?? 'business'].filter(Boolean),
        };
      case 'event':
        return {
          title: row.item.title,
          subtitle: excerpt(row.item.description) || joinParts([formatEventDate(row.item.pubDate), row.item.city]),
          meta: [formatEventDate(row.item.pubDate), row.item.city, row.item.eventType, row.item.sport].filter((x): x is string => Boolean(x)),
        };
      case 'stay':
        return {
          title: row.item.name,
          subtitle: joinParts([row.item.address, row.item.city]),
          meta: [row.item.listingType === 'hotel' ? 'Hotel' : 'Apartment', row.item.station].filter((x): x is string => Boolean(x)),
        };
      case 'realEstate':
        return {
          title: row.item.title,
          subtitle: excerpt(row.item.description) || joinParts([row.item.address, row.item.city]),
          meta: [row.item.propertyType, row.item.station].filter((x): x is string => Boolean(x)),
        };
      case 'article':
        return {
          title: row.item.title,
          subtitle: excerpt(row.item.body),
          meta: ['Guide'],
        };
      case 'stop':
        return {
          title: row.item.name,
          subtitle: joinParts([row.item.city, row.item.line]),
          meta: ['Rail stop'],
        };
    }
  }

  const visibleSections = filter === 'all' ? SECTIONS : SECTIONS.filter((section) => section.key === filter);
  const hasQuery = term.trim().length >= 2;
  const totalResults = rows.length;

  return (
    <Screen>
      <ScrollView contentContainerStyle={{ gap: 18, paddingBottom: 32, paddingTop: 4 }} keyboardShouldPersistTaps="handled">
        <BrandHeader subtitle="Search the whole app" />

        <Card>
          <SectionTitle title="Universal search" subtitle="Businesses, deals, events, places to stay, guides, and rail stops" />
          <View style={{ flexDirection: 'row', alignItems: 'stretch', gap: 8 }}>
            <View style={{ flex: 1, minWidth: 0 }}>
              <FieldInput
                placeholder="Search Light Rail Deals…"
                value={query}
                onChangeText={setQuery}
                returnKeyType="search"
                autoCorrect={false}
                autoCapitalize="none"
                autoFocus
              />
            </View>
            {query ? (
              <AppButton variant="secondary" onPress={() => setQuery('')}>
                Clear
              </AppButton>
            ) : null}
          </View>
          {hasQuery ? (
            <View style={{ flexDirection: 'row', gap: 8, flexWrap: 'wrap', marginTop: 10 }}>
              {(Object.keys(FILTER_LABELS) as FilterKind[]).map((key) => {
                const count = key === 'all' ? totalResults : counts[key];
                return (
                  <AppButton key={key} variant={filter === key ? 'primary' : 'secondary'} onPress={() => setFilter(key)}>
                    {`${FILTER_LABELS[key]}${hasQuery ? ` (${count})` : ''}`}
                  </AppButton>
                );
              })}
            </View>
          ) : null}
        </Card>

        {loading ? <Spinner /> : null}
        {error ? <Banner tone="error">{error}</Banner> : null}

        {!loading && !hasQuery ? (
          <Card>
            <SectionTitle title="Try a search" subtitle="Popular ways to explore the valley" />
            <View style={{ flexDirection: 'row', gap: 8, flexWrap: 'wrap' }}>
              {POPULAR_SEARCHES.map((item) => (
                <AppButton key={item} variant="secondary" onPress={() => setQuery(item)}>
                  {item}
                </AppButton>
              ))}
            </View>
          </Card>
        ) : null}

        {!loading && hasQuery && totalResults === 0 ? (
          <Banner tone="info">No results found for “{term}”. Try a business, cuisine, event, neighborhood, or rail stop.</Banner>
        ) : null}

        {hasQuery
          ? visibleSections.map((section) => {
              const sectionRows = rowsFor(section.key);
              if (!sectionRows.length) return null;
              return (
                <Card key={section.key}>
                  <SectionTitle title={section.title} subtitle={`${counts[section.key]} result${counts[section.key] === 1 ? '' : 's'}`} />
                  <View style={{ gap: 10 }}>
                    {sectionRows.map((row) => {
                      const content = rowContent(row);
                      return (
                        <Pressable
                          key={`${row.kind}-${row.item.id}`}
                          onPress={() => openRow(row)}
                          accessibilityRole="button"
                          accessibilityLabel={content.title}
                          style={({ pressed }) => ({
                            borderRadius: 12,
                            borderWidth: 1,
                            borderColor: colors.border,
                            backgroundColor: pressed ? colors.brand + '12' : colors.panel,
                            padding: 12,
                            flexDirection: 'row',
                            alignItems: 'center',
                            gap: 10,
                          })}
                        >
                          <View style={{ flex: 1, gap: 5 }}>
                            <Text style={{ color: colors.ink, fontSize: 15 * effectiveScale, fontWeight: '700' }} allowFontScaling={false}>
                              {content.title}
                            </Text>
                            {content.subtitle ? (
                              <Text style={{ color: colors.muted, fontSize: 13 * effectiveScale, lineHeight: 18 * effectiveScale }} allowFontScaling={false}>
                                {content.subtitle}
                              </Text>
                            ) : null}
                            {content.meta.length ? (
                              <View style={{ flexDirection: 'row', gap: 6, flexWrap: 'wrap' }}>
                                {content.meta.slice(0, 4).map((meta) => (
                                  <Pill key={meta} tone={row.kind === 'vendor' ? 'success' : 'neutral'}>
                                    {meta}
                                  </Pill>
                                ))}
                              </View>
                            ) : null}
                          </View>
                          <Text style={{ color: colors.subtle, fontSize: 20 * effectiveScale }} allowFontScaling={false}>›</Text>
                        </Pressable>
                      );
                    })}
                    {counts[section.key] > sectionRows.length ? (
                      <Text style={{ color: colors.muted, fontSize: 13 * effectiveScale, textAlign: 'center' }} allowFontScaling={false}>
                        Showing top {sectionRows.length} of {counts[section.key]} {section.emptyLabel}
                      </Text>
                    ) : null}
                  </View>
                </Card>
              );
            })
          : null}
      </ScrollView>
      <BusinessModal vendor={selectedVendor} onClose={() => setSelectedVendor(null)} />
    </Screen>
  );
}
