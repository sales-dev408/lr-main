import { useCallback, useMemo, useState } from 'react';
import { Pressable, RefreshControl, ScrollView, Text, View } from 'react-native';
import { Link, useFocusEffect } from 'expo-router';
import { LinearGradient } from 'expo-linear-gradient';
import { AppButton, Banner, Card, Pill, Screen, SectionTitle, Spinner } from '@/components/Ui';
import MapView, { Marker } from '@/components/MapView';
import {
  ALL_STAR_DAYS,
  ALL_STAR_EVENTS,
  ALL_STAR_TICKETS_URL,
  ALL_STAR_VENUES,
  ALL_STAR_VOTE_URL,
  ALL_STAR_WEEKEND_START,
  eventForId,
  eventsForDay,
  venueFor,
  type AllStarEvent,
} from '@/lib/allStar';
import { useAllStarFavorites, useAllStarSchedule } from '@/lib/allStarLists';
import { fetchNbaNews, type NbaNewsItem } from '@/lib/nbaNews';
import { openDirections, openExternal } from '@/lib/links';
import { posthog } from '@/lib/posthog';
import { fonts, nbaDarkTheme, nbaTheme } from '@/lib/theme';
import { useAppColorScheme } from '@/lib/colorScheme';
import { ThemeColorsOverride, useThemeColors } from '@/lib/useThemeColors';
import { useDynamicType } from '@/lib/dynamicType';

type Section = 'guide' | 'events' | 'schedule' | 'news';

const SECTIONS: { key: Section; label: string }[] = [
  { key: 'guide', label: 'Guide' },
  { key: 'events', label: 'Events' },
  { key: 'schedule', label: 'My Schedule' },
  { key: 'news', label: 'NBA News' },
];

// ---------------------------------------------------------------------------
// Countdown to All-Star Weekend tip-off (Feb 19, 2027).
// ---------------------------------------------------------------------------
function useCountdown(target: Date) {
  const [now, setNow] = useState(() => Date.now());
  useFocusEffect(
    useCallback(() => {
      setNow(Date.now());
      const id = setInterval(() => setNow(Date.now()), 30 * 1000);
      return () => clearInterval(id);
    }, []),
  );
  const diff = target.getTime() - now;
  if (diff <= 0) return null;
  const days = Math.floor(diff / 86400000);
  const hours = Math.floor((diff % 86400000) / 3600000);
  const minutes = Math.floor((diff % 3600000) / 60000);
  return { days, hours, minutes };
}

// ---------------------------------------------------------------------------
// Event card — favorite (♥) and My Schedule (+) actions plus ticket/directions.
// ---------------------------------------------------------------------------
function AllStarEventCard({ event }: { event: AllStarEvent }) {
  const colors = useThemeColors();
  const { effectiveScale } = useDynamicType();
  const favorites = useAllStarFavorites();
  const schedule = useAllStarSchedule();
  const favorite = favorites.has(event.id);
  const scheduled = schedule.has(event.id);
  const venue = venueFor(event.venueKey);

  return (
    <Card>
      <View style={{ flexDirection: 'row', alignItems: 'flex-start', gap: 8 }}>
        <View style={{ flex: 1, gap: 4 }}>
          <Text style={{ color: colors.ink, fontSize: 16 * effectiveScale, fontWeight: '800' }} allowFontScaling={false}>
            {event.name}
          </Text>
          <Text style={{ color: colors.brand, fontSize: 13 * effectiveScale, fontWeight: '700' }} allowFontScaling={false}>
            {event.dateLabel}
          </Text>
          <Text style={{ color: colors.muted, fontSize: 13 * effectiveScale }} allowFontScaling={false}>
            📍 {event.venueLabel ?? venue.name}
          </Text>
        </View>
        <Pressable
          onPress={() => {
            void favorites.toggle(event.id).then((added) => {
              posthog?.capture('allstar_event_favorited', { event_id: event.id, favorited: added });
            });
          }}
          accessibilityRole="button"
          accessibilityLabel={favorite ? `Remove ${event.name} from favorites` : `Add ${event.name} to favorites`}
          style={{ padding: 6 }}
        >
          <Text style={{ fontSize: 24 * effectiveScale, color: favorite ? colors.accent : colors.subtle }} allowFontScaling={false}>
            {favorite ? '♥' : '♡'}
          </Text>
        </Pressable>
      </View>

      {event.features ? (
        <Text style={{ color: colors.accent, fontSize: 12 * effectiveScale, fontWeight: '800', letterSpacing: 0.4 }} allowFontScaling={false}>
          FEATURING: {event.features}
        </Text>
      ) : null}
      <Text style={{ color: colors.muted, fontSize: 14 * effectiveScale, lineHeight: 20 * effectiveScale }} allowFontScaling={false}>
        {event.description}
      </Text>
      {event.note ? (
        <Text style={{ color: colors.muted, fontSize: 12 * effectiveScale, fontStyle: 'italic' }} allowFontScaling={false}>
          {event.note}
        </Text>
      ) : null}
      {event.price ? (
        <View style={{ flexDirection: 'row', gap: 6 }}>
          <Pill tone="success">{event.price}</Pill>
        </View>
      ) : null}

      <View style={{ flexDirection: 'row', gap: 8, flexWrap: 'wrap' }}>
        <AppButton
          onPress={() => {
            posthog?.capture('allstar_link_opened', { kind: 'tickets', event_id: event.id });
            openExternal(event.ticketsUrl, event.name);
          }}
          style={{ flexGrow: 1 }}
        >
          View Options · Tickets
        </AppButton>
        <AppButton
          variant="secondary"
          onPress={() => {
            void schedule.toggle(event.id).then((added) => {
              posthog?.capture('allstar_event_scheduled', { event_id: event.id, added });
            });
          }}
          style={{ flexGrow: 1 }}
        >
          {scheduled ? '✓ In My Schedule' : '+ My Schedule'}
        </AppButton>
        <AppButton
          variant="ghost"
          onPress={() => {
            posthog?.capture('allstar_directions_opened', { venue: venue.key, event_id: event.id });
            openDirections(venue.address);
          }}
        >
          Directions
        </AppButton>
      </View>
    </Card>
  );
}

// ---------------------------------------------------------------------------
// The All-Star tab is a mini app: its own hero header, segmented navigation,
// and four internal sections (Guide / Events / My Schedule / NBA News).
// ---------------------------------------------------------------------------
function AllStarApp() {
  const colors = useThemeColors();
  const { effectiveScale } = useDynamicType();
  const [section, setSection] = useState<Section>('guide');
  const [news, setNews] = useState<NbaNewsItem[]>([]);
  const [newsLoading, setNewsLoading] = useState(false);
  const [newsError, setNewsError] = useState<string | null>(null);
  const [refreshing, setRefreshing] = useState(false);
  const favorites = useAllStarFavorites();
  const schedule = useAllStarSchedule();
  const countdown = useCountdown(ALL_STAR_WEEKEND_START);

  useFocusEffect(
    useCallback(() => {
      posthog?.capture('allstar_tab_viewed');
    }, []),
  );

  const loadNews = useCallback(async () => {
    setNewsError(null);
    try {
      setNews(await fetchNbaNews());
    } catch {
      setNewsError('Could not load the NBA news feed.');
    }
  }, []);

  function startNewsLoad() {
    setNewsLoading(true);
    void loadNews().finally(() => setNewsLoading(false));
  }

  function selectSection(next: Section) {
    setSection(next);
    posthog?.capture('allstar_section_viewed', { section: next });
    // Load the news feed the first time the section is opened.
    if (next === 'news' && !news.length && !newsLoading && !newsError) {
      startNewsLoad();
    }
  }

  async function onRefresh() {
    setRefreshing(true);
    if (section === 'news') await loadNews();
    setRefreshing(false);
  }

  const scheduledEvents = useMemo(
    () => schedule.ids.map(eventForId).filter((e): e is AllStarEvent => Boolean(e)),
    [schedule.ids],
  );

  const guide = (
    <>
      {/* About + fan experiences */}
      <Card>
        <SectionTitle title="About NBA All-Star 2027" subtitle="Feb 19–21 · Downtown Phoenix" />
        <Text style={{ color: colors.muted, fontSize: 14 * effectiveScale, lineHeight: 20 * effectiveScale }} allowFontScaling={false}>
          The 76th NBA All-Star Game lands in downtown Phoenix for a weekend of basketball, music and culture.
          Everything is steps from the 3rd St/Jefferson &amp; Washington rail stations — ride the light rail to
          NBA House, the Music Festival at Hance Park, and the games at Mortgage Matchup Center.
        </Text>
      </Card>

      <Card>
        <SectionTitle title="Things to do around the game" subtitle="Fan experiences, concerts and more" />
        {ALL_STAR_EVENTS.slice(0, 5).map((event) => (
          <View key={event.id} style={{ flexDirection: 'row', gap: 10, paddingVertical: 6 }}>
            <Text style={{ color: colors.accent, fontSize: 14 * effectiveScale }} allowFontScaling={false}>●</Text>
            <View style={{ flex: 1 }}>
              <Text style={{ color: colors.ink, fontSize: 14 * effectiveScale, fontWeight: '700' }} allowFontScaling={false}>
                {event.name}
              </Text>
              <Text style={{ color: colors.muted, fontSize: 12 * effectiveScale }} allowFontScaling={false}>
                {event.dateLabel} · {event.venueLabel ?? venueFor(event.venueKey).name}
              </Text>
            </View>
          </View>
        ))}
        <AppButton
          variant="secondary"
          onPress={() => {
            posthog?.capture('allstar_link_opened', { kind: 'tickets_hub' });
            openExternal(ALL_STAR_TICKETS_URL, 'NBA All-Star 2027 Events');
          }}
        >
          All events &amp; tickets
        </AppButton>
      </Card>

      {/* Vote + tickets */}
      <Card>
        <SectionTitle title="Vote &amp; tickets" subtitle="Pick your starters, then grab seats" />
        <View style={{ flexDirection: 'row', gap: 8, flexWrap: 'wrap' }}>
          <AppButton
            onPress={() => {
              posthog?.capture('allstar_link_opened', { kind: 'vote' });
              openExternal(ALL_STAR_VOTE_URL, 'NBA All-Star Voting');
            }}
            style={{ flexGrow: 1 }}
          >
            🗳 Vote for All-Stars
          </AppButton>
          <AppButton
            variant="secondary"
            onPress={() => {
              posthog?.capture('allstar_link_opened', { kind: 'tickets' });
              openExternal(ALL_STAR_TICKETS_URL, 'NBA All-Star 2027 Tickets');
            }}
            style={{ flexGrow: 1 }}
          >
            🎟 Tickets &amp; events
          </AppButton>
        </View>
      </Card>

      {/* Venues: map + directions (directions are the one link allowed to leave the app) */}
      <Card>
        <SectionTitle title="Venues" subtitle="Three spots, all near the rail" />
        <View style={{ height: 180, borderRadius: 16, overflow: 'hidden' }}>
          <MapView
            style={{ flex: 1 }}
            initialRegion={{ latitude: 33.451, longitude: -112.0725, latitudeDelta: 0.035, longitudeDelta: 0.035 }}
          >
            {ALL_STAR_VENUES.map((venue) => (
              <Marker
                key={venue.key}
                coordinate={{ latitude: venue.latitude, longitude: venue.longitude }}
                title={venue.name}
                onPress={() => openDirections(venue.address)}
              />
            ))}
          </MapView>
        </View>
        {ALL_STAR_VENUES.map((venue) => (
          <View key={venue.key} style={{ flexDirection: 'row', alignItems: 'center', gap: 10, paddingVertical: 4 }}>
            <View style={{ flex: 1 }}>
              <Text style={{ color: colors.ink, fontSize: 14 * effectiveScale, fontWeight: '700' }} allowFontScaling={false}>
                {venue.name}
              </Text>
              <Text style={{ color: colors.muted, fontSize: 12 * effectiveScale }} allowFontScaling={false}>
                {venue.address}
              </Text>
            </View>
            <AppButton
              variant="secondary"
              onPress={() => {
                posthog?.capture('allstar_directions_opened', { venue: venue.key });
                openDirections(venue.address);
              }}
            >
              Directions
            </AppButton>
          </View>
        ))}
      </Card>

      <Card>
        <SectionTitle title="Plan your trip" subtitle="Everything along the rail for game weekend" />
        <View style={{ gap: 10 }}>
          <Link href="/restaurants" asChild>
            <AppButton variant="secondary">🍽 Game-day food &amp; drinks</AppButton>
          </Link>
          <Link href="/hotels" asChild>
            <AppButton variant="secondary">🏨 Hotels near the rail</AppButton>
          </Link>
          <Link href="/live" asChild>
            <AppButton variant="secondary">⚡ Plan train times</AppButton>
          </Link>
          <Link href="/sports" asChild>
            <AppButton variant="secondary">🏀 Suns schedule &amp; scores</AppButton>
          </Link>
          <Link href="/events" asChild>
            <AppButton variant="secondary">★ More events</AppButton>
          </Link>
        </View>
      </Card>
    </>
  );

  const events = (
    <>
      {ALL_STAR_EVENTS.map((event) => (
        <AllStarEventCard key={event.id} event={event} />
      ))}
    </>
  );

  const scheduleSection = (
    <>
      <Card>
        <SectionTitle
          title="My schedule"
          subtitle={
            scheduledEvents.length
              ? `${scheduledEvents.length} event${scheduledEvents.length === 1 ? '' : 's'} saved`
              : 'Add events with “+ My Schedule” to build your weekend'
          }
        />
        {scheduledEvents.length === 0 ? (
          <Text style={{ color: colors.muted, fontSize: 14 * effectiveScale }} allowFontScaling={false}>
            Nothing saved yet — open the Events tab and tap “+ My Schedule” on anything you don’t want to miss.
            Favoriting with ♥ also marks events you love.
          </Text>
        ) : (
          ALL_STAR_DAYS.map((day) => {
            const items = eventsForDay(day.key).filter((e) => schedule.has(e.id));
            if (!items.length) return null;
            return (
              <View key={day.key}>
                <Text style={{ color: colors.brand, fontSize: 13 * effectiveScale, fontWeight: '800', letterSpacing: 0.4 }} allowFontScaling={false}>
                  {day.title.toUpperCase()}
                </Text>
                {items.map((event) => (
                  <View key={event.id} style={{ flexDirection: 'row', alignItems: 'center', gap: 10, paddingVertical: 4 }}>
                    <Text style={{ color: colors.accent, fontSize: 13 * effectiveScale, width: 110 }} allowFontScaling={false}>
                      {event.times?.[day.key] ?? ''}
                    </Text>
                    <Text style={{ flex: 1, color: colors.ink, fontSize: 14 * effectiveScale, fontWeight: '600' }} allowFontScaling={false}>
                      {event.name}
                    </Text>
                    <Pressable
                      onPress={() => void schedule.toggle(event.id)}
                      accessibilityRole="button"
                      accessibilityLabel={`Remove ${event.name} from my schedule`}
                      style={{ padding: 4 }}
                    >
                      <Text style={{ color: colors.subtle, fontSize: 15 * effectiveScale }} allowFontScaling={false}>✕</Text>
                    </Pressable>
                  </View>
                ))}
              </View>
            );
          })
        )}
      </Card>

      {ALL_STAR_DAYS.map((day) => (
        <Card key={day.key}>
          <SectionTitle title={day.title} subtitle="Full-day lineup" />
          {eventsForDay(day.key).map((event, index) => (
            <View
              key={event.id}
              style={{
                flexDirection: 'row',
                alignItems: 'center',
                gap: 10,
                paddingVertical: 8,
                borderBottomWidth: index === eventsForDay(day.key).length - 1 ? 0 : 1,
                borderBottomColor: colors.border,
              }}
            >
              <Text style={{ color: colors.accent, fontSize: 13 * effectiveScale, fontWeight: '700', width: 110 }} allowFontScaling={false}>
                {event.times?.[day.key] ?? 'All day'}
              </Text>
              <View style={{ flex: 1 }}>
                <Text style={{ color: colors.ink, fontSize: 14 * effectiveScale, fontWeight: '700' }} allowFontScaling={false}>
                  {event.name}
                </Text>
                <Text style={{ color: colors.muted, fontSize: 12 * effectiveScale }} allowFontScaling={false}>
                  {event.venueLabel ?? venueFor(event.venueKey).name}
                </Text>
              </View>
              {favorites.has(event.id) ? (
                <Text style={{ color: colors.accent, fontSize: 14 * effectiveScale }} allowFontScaling={false}>♥</Text>
              ) : null}
            </View>
          ))}
        </Card>
      ))}
    </>
  );

  const newsSection = (
    <Card>
      <SectionTitle title="NBA news" subtitle="Latest from ESPN" />
      {newsLoading ? <Spinner /> : null}
      {newsError ? (
        <View style={{ gap: 10 }}>
          <Banner tone="error">{newsError}</Banner>
          <AppButton variant="secondary" onPress={startNewsLoad}>
            Retry
          </AppButton>
          <AppButton
            variant="ghost"
            onPress={() => {
              posthog?.capture('allstar_link_opened', { kind: 'news_fallback' });
              openExternal('https://www.espn.com/nba/', 'ESPN NBA');
            }}
          >
            Read NBA news on ESPN ↗
          </AppButton>
        </View>
      ) : null}
      {news.map((item) => (
        <Pressable
          key={item.link}
          onPress={() => {
            posthog?.capture('allstar_link_opened', { kind: 'news' });
            openExternal(item.link, item.title);
          }}
          accessibilityRole="link"
          accessibilityLabel={item.title}
          style={({ pressed }) => ({
            paddingVertical: 10,
            borderBottomWidth: 1,
            borderBottomColor: colors.border,
            opacity: pressed ? 0.6 : 1,
          })}
        >
          <Text style={{ color: colors.ink, fontSize: 14 * effectiveScale, fontWeight: '700' }} allowFontScaling={false}>
            {item.title}
          </Text>
          {item.description ? (
            <Text numberOfLines={2} style={{ color: colors.muted, fontSize: 12 * effectiveScale, marginTop: 2 }} allowFontScaling={false}>
              {item.description}
            </Text>
          ) : null}
          {item.pubDate ? (
            <Text style={{ color: colors.subtle, fontSize: 11 * effectiveScale, marginTop: 4 }} allowFontScaling={false}>
              {new Date(item.pubDate).toLocaleDateString([], { month: 'short', day: 'numeric' })} · ESPN ↗
            </Text>
          ) : null}
        </Pressable>
      ))}
    </Card>
  );

  return (
    <Screen>
      <ScrollView
        contentContainerStyle={{ gap: 16, paddingBottom: 32, paddingTop: 4 }}
        refreshControl={<RefreshControl refreshing={refreshing} onRefresh={() => void onRefresh()} />}
      >
        {/* Mini-app header */}
        <LinearGradient
          colors={['#1d1160', '#e56020']}
          start={{ x: 0, y: 0 }}
          end={{ x: 1, y: 1 }}
          style={{ borderRadius: 24, padding: 20, gap: 6 }}
        >
          <Text
            style={{ color: '#fff', fontSize: 26 * effectiveScale, fontWeight: '800', fontFamily: fonts.display, letterSpacing: 0.5 }}
            allowFontScaling={false}
          >
            🏀 NBA ALL-STAR 2027
          </Text>
          <Text style={{ color: 'rgba(255,255,255,0.85)', fontSize: 14 * effectiveScale }} allowFontScaling={false}>
            February 19–21 · Downtown Phoenix
          </Text>
          <Text style={{ color: '#fff', fontSize: 15 * effectiveScale, fontWeight: '700', marginTop: 6 }} allowFontScaling={false}>
            {countdown
              ? `Tip-off in ${countdown.days}d ${countdown.hours}h ${countdown.minutes}m`
              : 'All-Star Weekend is here!'}
          </Text>
        </LinearGradient>

        {/* Internal mini-app navigation */}
        <View style={{ flexDirection: 'row', gap: 6, flexWrap: 'wrap' }}>
          {SECTIONS.map((s) => {
            const active = section === s.key;
            return (
              <Pressable
                key={s.key}
                onPress={() => selectSection(s.key)}
                accessibilityRole="button"
                accessibilityState={{ selected: active }}
                style={{
                  borderRadius: 999,
                  paddingVertical: 8,
                  paddingHorizontal: 14,
                  backgroundColor: active ? colors.brand : colors.panel,
                  borderWidth: 1,
                  borderColor: active ? colors.brand : colors.border,
                }}
              >
                <Text
                  style={{ color: active ? '#fff' : colors.ink, fontSize: 13 * effectiveScale, fontWeight: '700' }}
                  allowFontScaling={false}
                >
                  {s.label}
                </Text>
              </Pressable>
            );
          })}
        </View>

        {section === 'guide' ? guide : null}
        {section === 'events' ? events : null}
        {section === 'schedule' ? scheduleSection : null}
        {section === 'news' ? newsSection : null}
      </ScrollView>
    </Screen>
  );
}

// This tab always renders the NBA All-Star palette, whether or not the admin
// dashboard's NBA theme mode is enabled app-wide.
export default function AllStarScreen() {
  const { scheme } = useAppColorScheme();
  const nbaColors = scheme === 'dark' ? nbaDarkTheme : nbaTheme;
  return (
    <ThemeColorsOverride colors={nbaColors}>
      <AllStarApp />
    </ThemeColorsOverride>
  );
}
