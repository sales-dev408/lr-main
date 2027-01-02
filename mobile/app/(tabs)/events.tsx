import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { FlatList, Image, Linking, Platform, RefreshControl, Text, useWindowDimensions, View } from 'react-native';
import { useFocusEffect, useLocalSearchParams } from 'expo-router';
import { AppButton, Banner, BrandHeader, FieldInput, GlassCard, Pill, Screen, SectionTitle, Spinner } from '@/components/Ui';
import { LinkifiedText } from '@/components/LinkifiedText';
import { ScrollToTopButton } from '@/components/ScrollToTopButton';
import { SimpleListPicker } from '@/components/SimpleListPicker';
import { getEvents, subscribeAppState } from '@/lib/api';
import { openExternal } from '@/lib/links';
import { searchScore } from '@/lib/search';
// Automatic event notifications disabled - only admin can manually trigger push notifications
// import { scheduleEventNotifications } from '@/lib/notifications';
import { useThemeColors } from '@/lib/useThemeColors';
import { useDynamicType } from '@/lib/dynamicType';
import type { RssEvent } from '@/lib/types';
import type { TeamScheduleEvent } from '@/lib/teamSchedules';
import {
  DATE_ONLY_RE,
  PHOENIX_TIME_ZONE,
  addDateOnlyDays,
  dateOnlyWeekday,
  endOfEventDate,
  nextPhoenixMonthDateKey,
  parseEventDate,
  phoenixDateKey,
} from '@/lib/eventDates';

type ViewMode = 'all' | 'day' | 'week' | 'month';

const MIN_CARD_WIDTH = 340;
const MAX_COLUMNS = 3;
const DAY_MS = 24 * 60 * 60 * 1000;

type AzEventsModule = typeof import('@/lib/azEvents');
type TeamSchedulesModule = typeof import('@/lib/teamSchedules');

let azEventsModuleCache: AzEventsModule | null = null;
let teamSchedulesModuleCache: TeamSchedulesModule | null = null;
let statewideEventsCache: RssEvent[] | null = null;
let sportsEventsCache: RssEvent[] | null = null;

function getAzEventsModule(): AzEventsModule {
  if (!azEventsModuleCache) {
    // The statewide events dataset is large; evaluate it only when this tab renders.
    // eslint-disable-next-line @typescript-eslint/no-require-imports
    azEventsModuleCache = require('@/lib/azEvents') as AzEventsModule;
  }
  return azEventsModuleCache;
}

function getTeamSchedulesModule(): TeamSchedulesModule {
  if (!teamSchedulesModuleCache) {
    // Keep the sports schedule bundle out of the initial Events tab evaluation.
    // eslint-disable-next-line @typescript-eslint/no-require-imports
    teamSchedulesModuleCache = require('@/lib/teamSchedules') as TeamSchedulesModule;
  }
  return teamSchedulesModuleCache;
}

function cityFromLocation(location: string): string | null {
  const trimmed = location.trim();
  if (!trimmed) return null;
  if (/^mesa arts center|^mesa amphitheatre/i.test(trimmed)) return 'Mesa';
  return trimmed.split('/')[0]?.trim() || trimmed;
}

function normalizeEventText(value: string): string {
  return value.toLowerCase().replace(/[^a-z0-9]+/g, ' ').trim();
}

function localDateKey(pubDate: string | null): string {
  if (!pubDate) return 'undated';
  if (DATE_ONLY_RE.test(pubDate)) return pubDate;
  const key = phoenixDateKey(pubDate);
  return key || pubDate;
}

function stripTrailingEventTime(title: string): string {
  return title.replace(/(?:\s*[—–-]\s*)?\d{1,2}(?::\d{2})?\s*(?:a\.?m\.?|p\.?m\.?|noon)$/i, '').trim();
}

function looseEventKey(title: string, pubDate: string | null): string {
  return `${normalizeEventText(stripTrailingEventTime(title))}:${localDateKey(pubDate)}`;
}

const GENERIC_EVENT_TOKENS = new Set([
  'the', 'a', 'an', 'and', 'with', 'at', 'in', 'of', 'for', 'to', 'from', 'on',
  'nye', 'new', 'year', 'years', 'eve', 'holiday', 'party', 'celebration', 'show',
  'concert', 'live', 'dinner', 'special', 'event', 'events', 'annual', 'phoenix', 'arizona', 'az',
]);

function eventTokens(text: string): Set<string> {
  const canonical = text
    .replace(/new\s+year(?:'|’)s\s+eve/gi, 'nye')
    .replace(/new\s+year(?:'|’)s\s+day/gi, 'nyd');
  return new Set(
    normalizeEventText(canonical)
      .split(' ')
      .filter((token) => token.length > 1 && !/^\d+$/.test(token)),
  );
}

function significantEventTokens(text: string): Set<string> {
  return new Set([...eventTokens(text)].filter((token) => !GENERIC_EVENT_TOKENS.has(token)));
}

function eventLocationText(event: RssEvent): string {
  const description = event.description ?? '';
  const explicit = /(?:^|\n)Location:\s*([^\n]+)/i.exec(description);
  if (explicit) return explicit[1] ?? '';
  if (event.sourceName === 'Arizona statewide calendar') return description.split('·')[0]?.trim() ?? '';
  return '';
}

const GENERIC_LOCATION_TOKENS = new Set(['theater', 'theatre', 'center', 'hall', 'arena', 'civic', 'convention']);

function locationEventTokens(text: string): Set<string> {
  return new Set([...significantEventTokens(text)].filter((token) => !GENERIC_LOCATION_TOKENS.has(token)));
}

function explicitLocationCity(location: string): string | null {
  const slashCity = location.split('/')[0]?.trim();
  if (slashCity && location.includes('/')) return slashCity;
  const commaParts = location.split(',').map((part) => part.trim()).filter(Boolean);
  if (commaParts.length < 2) return null;
  const last = commaParts[commaParts.length - 1]!;
  if (/^(az|arizona)$/i.test(last)) return commaParts[commaParts.length - 2] ?? null;
  return last;
}

function compatibleCityNames(a: string, b: string): boolean {
  if (!a || !b || a === b) return true;
  return a.startsWith(`${b} `) || b.startsWith(`${a} `);
}

interface EventMatchSignature {
  titleTokens: Set<string>;
  distinctiveTitleTokens: Set<string>;
  allTokens: Set<string>;
  locationTokens: Set<string>;
}

function eventMatchSignature(event: RssEvent): EventMatchSignature {
  const title = stripTrailingEventTime(event.title);
  const location = eventLocationText(event);
  const titleTokens = eventTokens(title);
  const locationTokens = locationEventTokens(location);
  return {
    titleTokens,
    distinctiveTitleTokens: significantEventTokens(title),
    allTokens: new Set([...titleTokens, ...locationTokens]),
    locationTokens,
  };
}

function intersectTokens(a: Set<string>, b: Set<string>): Set<string> {
  return new Set([...a].filter((token) => b.has(token)));
}

function subtractTokens(tokens: Set<string>, excluded: Set<string>): Set<string> {
  return new Set([...tokens].filter((token) => !excluded.has(token)));
}

// Dynamic admin/RSS rows and curated statewide rows often describe the same
// event with slightly different titles ("Emo Nite Phoenix" vs. "Emo Nite –
// The Van Buren"). Title words are the primary evidence; venue and city text
// can support or disambiguate a match, but venue overlap alone is not enough
// for unrelated shows at the same venue.
function crossSourceEventScore(dynamicEvent: RssEvent, statewideEvent: RssEvent, dynamicSignature: EventMatchSignature, statewideSignature: EventMatchSignature, requireLocationEvidence = false): number {
  if (!dynamicEvent.pubDate || !statewideEvent.pubDate) return 0;
  if (phoenixDateKey(dynamicEvent.pubDate) !== phoenixDateKey(statewideEvent.pubDate)) return 0;

  const dynamicLocationText = eventLocationText(dynamicEvent);
  const statewideLocationText = eventLocationText(statewideEvent);
  const dynamicCity = normalizeEventText(dynamicEvent.city ?? explicitLocationCity(dynamicLocationText) ?? '');
  const statewideCity = normalizeEventText(statewideEvent.city ?? explicitLocationCity(statewideLocationText) ?? '');
  if (!compatibleCityNames(dynamicCity, statewideCity)) return 0;

  const venueTokens = new Set([...dynamicSignature.locationTokens, ...statewideSignature.locationTokens]);
  const titleOverlap = intersectTokens(dynamicSignature.titleTokens, statewideSignature.titleTokens);
  const nonVenueTitleOverlap = subtractTokens(titleOverlap, venueTokens);
  const distinctiveTitleOverlap = subtractTokens(intersectTokens(dynamicSignature.distinctiveTitleTokens, statewideSignature.distinctiveTitleTokens), venueTokens);
  const venueEvidenceTokens = new Set([
    ...intersectTokens(dynamicSignature.titleTokens, statewideSignature.locationTokens),
    ...intersectTokens(statewideSignature.titleTokens, dynamicSignature.locationTokens),
    ...intersectTokens(dynamicSignature.locationTokens, statewideSignature.locationTokens),
  ]);
  const hasVenueEvidence = venueEvidenceTokens.size > 0;
  const hasCityEvidence = !!(dynamicCity && statewideCity);
  if (requireLocationEvidence && !hasVenueEvidence && !hasCityEvidence) return 0;

  const hasDistinctiveTitleEvidence = distinctiveTitleOverlap.size > 0;
  const hasRepeatedGenericTitleEvidence = nonVenueTitleOverlap.size >= 2;
  if (distinctiveTitleOverlap.size < 2 && !hasVenueEvidence) return 0;
  if (!hasDistinctiveTitleEvidence && !(hasRepeatedGenericTitleEvidence && hasVenueEvidence)) return 0;

  let score = 0;
  const titleContainment = titleOverlap.size / Math.max(1, Math.min(dynamicSignature.titleTokens.size, statewideSignature.titleTokens.size));
  if (titleOverlap.size >= 2 && titleContainment >= 0.5) score = 2 + titleContainment;

  const allOverlap = intersectTokens(dynamicSignature.allTokens, statewideSignature.allTokens);
  const allContainment = allOverlap.size / Math.max(1, Math.min(dynamicSignature.allTokens.size, statewideSignature.allTokens.size));
  if (allOverlap.size >= 3 && allContainment >= 0.6) score = Math.max(score, allContainment);
  return score > 0 && hasVenueEvidence ? score + 0.25 : score;
}

function normalizeEventKey(title: string, pubDate: string | null, city?: string | null): string {
  return `${looseEventKey(title, pubDate)}:${normalizeEventText(city ?? '')}`;
}

function sameNormalizedEventTitle(a: string, b: string): boolean {
  return normalizeEventText(stripTrailingEventTime(a)) === normalizeEventText(stripTrailingEventTime(b));
}

function curatedDateCorrection(dynamicEvent: RssEvent, statewideEvent: RssEvent): boolean {
  if (!sameNormalizedEventTitle(dynamicEvent.title, statewideEvent.title)) return false;
  // Only correct exact-title, single-day curated rows. Nearby dates in a
  // multi-day run can be distinct performances rather than data-entry typos.
  if (!/^\s*[a-z]+\.?\s+\d{1,2}\s*$/i.test(statewideEvent.displayDate ?? '')) return false;
  if (!dynamicEvent.pubDate || !statewideEvent.pubDate || !DATE_ONLY_RE.test(dynamicEvent.pubDate)) return false;
  const dynamicDay = phoenixDateKey(dynamicEvent.pubDate);
  const statewideDay = phoenixDateKey(statewideEvent.pubDate);
  if (!dynamicDay || !statewideDay) return false;
  const dynamicTime = parseEventDate(dynamicDay).getTime();
  const statewideTime = parseEventDate(statewideDay).getTime();
  return Math.abs(dynamicTime - statewideTime) <= DAY_MS;
}

function curatedDateKey(event: RssEvent): string | null {
  return event.pubDate ? phoenixDateKey(event.pubDate) || null : null;
}

function hasAdjacentStatewideTitle(events: RssEvent[], event: RssEvent): boolean {
  const day = curatedDateKey(event);
  if (!day) return false;
  const time = parseEventDate(day).getTime();
  return events.some((other) => {
    if (other === event || !sameNormalizedEventTitle(other.title, event.title)) return false;
    const otherDay = curatedDateKey(other);
    if (!otherDay) return false;
    return Math.abs(parseEventDate(otherDay).getTime() - time) <= 2 * DAY_MS;
  });
}

const DEFAULT_TEAM_SPORT: Record<string, string> = {
  suns: 'Basketball',
  rising: 'Soccer',
  cardinals: 'Football',
  dbacks: 'Baseball',
};

const TEAM_HOME_CITY: Record<string, string> = {
  asu: 'Tempe',
  ua: 'Tucson',
  gcu: 'Phoenix',
  suns: 'Phoenix',
  rising: 'Phoenix',
  cardinals: 'Glendale',
  dbacks: 'Phoenix',
};

const TEAM_EVENT_TITLE_RE = /^(?:phoenix suns\b|arizona cardinals\b|phoenix rising\b|asu\b|arizona state\b|gcu\b|grand canyon\b|arizona wildcats\b|arizona (?:men's|women's|men's\/women's|football|basketball)\b)/i;
const SPORTS_CATEGORY_RE = /nba|nfl|sports?|basketball|football|hockey|baseball|softball|soccer|swimming|diving|tennis|golf|gymnastics|wrestling|lacrosse|water polo|volleyball/i;

function coveredBySportsTab(title: string, category: string): boolean {
  return TEAM_EVENT_TITLE_RE.test(title) && SPORTS_CATEGORY_RE.test(category);
}

function scheduleDateTime(date: string, time?: string): string {
  if (!time) return date;
  const match = /^(\d{1,2}):(\d{2})\s*(AM|PM)$/i.exec(time.trim());
  if (!match) return date;
  let hour = Number(match[1]) % 12;
  if (match[3]!.toUpperCase() === 'PM') hour += 12;
  return `${date}T${String(hour).padStart(2, '0')}:${match[2]}:00`;
}

function cityFromVenue(venue?: string): string | null {
  if (!venue) return null;
  return /\b(Phoenix|Tempe|Glendale|Tucson|Scottsdale|Mesa|Chandler|Gilbert|Peoria|Flagstaff)\b/i.exec(venue)?.[1] ?? null;
}

function sportsEventCity(teamId: string, event: TeamScheduleEvent): string | null {
  const venueCity = cityFromVenue(event.venue);
  if (venueCity) return venueCity;
  if (!/^vs\.?\s/i.test(event.title)) return null;
  // Neutral-site events often use 'vs.' while naming an out-of-town venue.
  // Only use the team's home city when the venue is empty or a local arena name.
  if (event.venue?.includes(',')) return null;
  return TEAM_HOME_CITY[teamId] ?? null;
}

function teamMentions(text: string, teamId: string): boolean {
  const aliases: Record<string, string[]> = {
    asu: ['asu', 'arizona state', 'sun devils'],
    ua: ['arizona', 'wildcats'],
    gcu: ['gcu', 'grand canyon', 'antelopes'],
    suns: ['suns'],
    rising: ['rising'],
    cardinals: ['cardinals'],
    dbacks: ['d backs', 'diamondbacks'],
  };
  const padded = ` ${normalizeEventText(text)} `;
  return (aliases[teamId] ?? []).some((alias) => padded.includes(` ${alias} `));
}

function sameSportsEvent(
  aTeam: string,
  aEvent: { date: string; time?: string; sport?: string; title: string; venue?: string },
  bTeam: string,
  bEvent: { date: string; time?: string; sport?: string; title: string; venue?: string },
): boolean {
  if (aEvent.date !== bEvent.date) return false;
  if ((aEvent.sport ?? DEFAULT_TEAM_SPORT[aTeam]) !== (bEvent.sport ?? DEFAULT_TEAM_SPORT[bTeam])) return false;
  if (aEvent.time && bEvent.time && aEvent.time !== bEvent.time) return false;
  const aText = `${aEvent.title} ${aEvent.venue ?? ''}`;
  const bText = `${bEvent.title} ${bEvent.venue ?? ''}`;
  return teamMentions(aText, bTeam) && teamMentions(bText, aTeam);
}

function getSportsScheduleEvents(): RssEvent[] {
  if (sportsEventsCache) return sportsEventsCache;
  const schedulesModule = getTeamSchedulesModule();
  const accepted: Array<{ teamId: string; event: TeamScheduleEvent; item: RssEvent }> = [];

  for (const team of schedulesModule.TEAM_SCHEDULES) {
    team.events.forEach((event, index) => {
      const duplicate = accepted.some((existing) =>
        existing.teamId !== team.id && sameSportsEvent(existing.teamId, existing.event, team.id, event),
      );
      if (duplicate) return;

      const schoolLabel = team.id === 'asu' ? 'ASU' : team.id === 'ua' ? 'Arizona' : team.id === 'gcu' ? 'GCU' : team.name;
      const sportLabel = event.sport ? `${schoolLabel} ${event.sport}` : team.name;
      const title = /^(?:vs\.?|at)\s/i.test(event.title) ? `${sportLabel} ${event.title}` : `${sportLabel}: ${event.title}`;
      accepted.push({
        teamId: team.id,
        event,
        item: {
          id: `sports-${team.id}-${event.date}-${index}`,
          title,
          description: [event.venue, event.note, team.name].filter(Boolean).join(' · ') || null,
          link: team.url,
          pubDate: scheduleDateTime(event.date, event.time),
          endDate: endOfEventDate(event.endDate ?? event.date).toISOString(),
          displayDate: schedulesModule.formatEventDate(event),
          sourceName: 'Arizona sports schedules',
          imageUrl: null,
          city: sportsEventCity(team.id, event),
          sport: event.sport ?? DEFAULT_TEAM_SPORT[team.id] ?? 'Sports',
          eventType: 'Sports',
        },
      });
    });
  }

  sportsEventsCache = accepted.map(({ item }) => item);
  return sportsEventsCache;
}

function getStatewideEvents(): RssEvent[] {
  if (statewideEventsCache) return statewideEventsCache;
  const az = getAzEventsModule();
  statewideEventsCache = az.AZ_EVENT_MONTHS.flatMap((month) =>
    month.events.filter((event) => !coveredBySportsTab(event.name, event.category)).map((event, index) => {
      const range = az.azEventRange(event.date, month.month);
      const inclusiveEnd = range ? new Date(range.end.getTime()) : null;
      if (inclusiveEnd) inclusiveEnd.setTime(inclusiveEnd.getTime() + 24 * 60 * 60 * 1000 - 1);
      return {
        id: `az-${month.month}-${index}`,
        title: event.name,
        description: [event.location, event.category, az.AZ_ADMISSION_LABELS[event.admission]].filter(Boolean).join(' · '),
        link: event.url.trim() ? event.url : null,
        pubDate: range ? range.start.toISOString() : null,
        endDate: inclusiveEnd ? inclusiveEnd.toISOString() : null,
        displayDate: event.date,
        sourceName: 'Arizona statewide calendar',
        imageUrl: null,
        city: cityFromLocation(event.location),
        sport: /nba|nfl|football|basketball|baseball|hockey|softball|running|cycling|rodeo|sports/i.test(event.category) ? event.category : null,
        eventType: event.category,
      } satisfies RssEvent;
    }),
  );
  return statewideEventsCache;
}

function formatDateTime(iso: string | null | undefined) {
  if (!iso) return '';
  const dateOnly = DATE_ONLY_RE.test(iso);
  const d = parseEventDate(iso);
  if (Number.isNaN(d.getTime())) return iso;
  if (dateOnly) {
    // Date-only events (no specific time set): show just the date.
    return d.toLocaleDateString([], { timeZone: PHOENIX_TIME_ZONE, weekday: 'short', month: 'short', day: 'numeric' });
  }
  return d.toLocaleString([], { timeZone: PHOENIX_TIME_ZONE, weekday: 'short', month: 'short', day: 'numeric', hour: 'numeric', minute: '2-digit' });
}

function formatEventDateLabel(item: RssEvent): string {
  const base = item.displayDate ?? formatDateTime(item.pubDate);
  if (!item.displayDate || !item.pubDate || DATE_ONLY_RE.test(item.pubDate)) return base;
  if (item.sourceName === 'Arizona statewide calendar') return base;
  const date = parseEventDate(item.pubDate);
  if (Number.isNaN(date.getTime())) return base;
  const time = date.toLocaleTimeString([], { timeZone: PHOENIX_TIME_ZONE, hour: 'numeric', minute: '2-digit' });
  return base.includes(time) ? base : `${base} · ${time}`;
}

// Date-only events (no time-of-day set) remain visible through the end of
// their day rather than expiring at midnight.
function isPastEvent(item: RssEvent): boolean {
  if (item.endDate) {
    const end = new Date(item.endDate);
    if (!Number.isNaN(end.getTime())) return end.getTime() < Date.now();
  }
  if (!item.pubDate) return false;
  const dateOnly = DATE_ONLY_RE.test(item.pubDate);
  const d = dateOnly ? endOfEventDate(item.pubDate) : parseEventDate(item.pubDate);
  if (Number.isNaN(d.getTime())) return false;
  return d.getTime() < Date.now();
}

const VAGUE_EVENT_DATE_RE = /\b(?:tbd|tba|unknown|undated|ongoing|tentative|daily|weekly|weekdays?|weekends?|mondays?|tuesdays?|wednesdays?|thursdays?|fridays?|saturdays?|sundays?)\b/i;
const BARE_MONTH_EVENT_DATE_RE = /^\s*(?:january|february|march|april|may|june|july|august|september|october|november|december)\s*$/i;

function eventDateSpecificity(item: RssEvent): number {
  if (!item.pubDate) return 4;
  const startTime = parseEventDate(item.pubDate).getTime();
  if (Number.isNaN(startTime)) return 4;

  const displayDate = item.displayDate ?? '';
  if (VAGUE_EVENT_DATE_RE.test(displayDate) || BARE_MONTH_EVENT_DATE_RE.test(displayDate)) return 3;
  if (!displayDate && /\b(?:every|each)\s+(?:monday|tuesday|wednesday|thursday|friday|saturday|sunday)\b|\bongoing\b/i.test(item.title)) return 3;

  const endTime = item.endDate ? parseEventDate(item.endDate).getTime() : NaN;
  if (!Number.isNaN(endTime) && endTime - startTime > 31 * DAY_MS) return 2;

  return 0;
}

function hasSpecificClockTime(item: RssEvent): boolean {
  return item.sourceName !== 'Arizona statewide calendar' && !!item.pubDate && !DATE_ONLY_RE.test(item.pubDate);
}

// Specific dated events first, then long-running bounded listings, vague or
// recurring dates, and finally unknown/unparsable dates. Within the same day,
// rows with a real start time come before date-only rows.
function compareByTime(a: RssEvent, b: RssEvent): number {
  const rankDelta = eventDateSpecificity(a) - eventDateSpecificity(b);
  if (rankDelta) return rankDelta;
  const aTime = a.pubDate ? parseEventDate(a.pubDate).getTime() : NaN;
  const bTime = b.pubDate ? parseEventDate(b.pubDate).getTime() : NaN;
  const aValid = !Number.isNaN(aTime);
  const bValid = !Number.isNaN(bTime);
  if (aValid && bValid) {
    const aDay = phoenixDateKey(a.pubDate!);
    const bDay = phoenixDateKey(b.pubDate!);
    if (aDay !== bDay) return aDay.localeCompare(bDay);
    const timeSpecificDelta = Number(hasSpecificClockTime(b)) - Number(hasSpecificClockTime(a));
    if (timeSpecificDelta) return timeSpecificDelta;
    if (aTime !== bTime) return aTime - bTime;
  } else if (aValid !== bValid) {
    return aValid ? -1 : 1;
  }
  return a.title.localeCompare(b.title);
}

// Filter events by view mode (all/day/week/month)
function filterByViewMode(events: RssEvent[], mode: ViewMode): RssEvent[] {
  if (mode === 'all') return events;
  
  const todayKey = phoenixDateKey(new Date());
  const endOfDayKey = addDateOnlyDays(todayKey, 1);
  const endOfWeekKey = addDateOnlyDays(todayKey, 7 - dateOnlyWeekday(todayKey));
  const endOfMonthKey = nextPhoenixMonthDateKey(todayKey);

  return events.filter((event) => {
    if (!event.pubDate) return false;
    const eventStartKey = phoenixDateKey(event.pubDate);
    const eventEndKey = event.endDate ? phoenixDateKey(event.endDate) : eventStartKey;
    const windowEndKey = mode === 'day' ? endOfDayKey : mode === 'week' ? endOfWeekKey : endOfMonthKey;
    return eventStartKey < windowEndKey && eventEndKey >= todayKey;
  });
}

function eventLinkLabel(url: string): string {
  try {
    const host = new URL(url).hostname.replace(/^www\./, '');
    return host ? `🌐 Event details · ${host}` : '🌐 Event details';
  } catch {
    return '🌐 Event details';
  }
}

function formatPhoneForDisplay(phone: string): string {
  const digits = phone.replace(/\D/g, '');
  if (digits.length === 10) {
    return `(${digits.slice(0, 3)}) ${digits.slice(3, 6)}-${digits.slice(6)}`;
  }
  return phone;
}

export default function EventsScreen() {
  const colors = useThemeColors();
  const { effectiveScale } = useDynamicType();
  const { width } = useWindowDimensions();
  const searchParams = useLocalSearchParams<{ q?: string }>();
  const [items, setItems] = useState<RssEvent[]>([]);
  const [search, setSearch] = useState('');
  const [searchTerm, setSearchTerm] = useState('');
  const [loading, setLoading] = useState(true);
  const [refreshing, setRefreshing] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [cityFilter, setCityFilter] = useState('');
  const [sportFilter, setSportFilter] = useState('');
  const [typeFilter, setTypeFilter] = useState('');
  const [viewMode, setViewMode] = useState<ViewMode>('all');
  const [filtersOpen, setFiltersOpen] = useState(false);
  const [showScrollTop, setShowScrollTop] = useState(false);
  const listRef = useRef<FlatList<RssEvent>>(null);

  const gap = 16;
  // Screen padding mirrors Ui.tsx: responsive to width AND scaled by the
  // user's text-size multiplier. Keeping this in sync prevents cards from
  // overflowing and overlapping horizontally.
  const screenPadding = Math.round(Math.min(24, Math.max(16, width * 0.05)) * effectiveScale);
  // The Screen wrapper already pads the content; only subtract that padding so
  // cards can use the full content width instead of being double-inset.
  const availableWidth = width - screenPadding * 2;
  const columns = Math.min(MAX_COLUMNS, Math.max(1, Math.floor(availableWidth / MIN_CARD_WIDTH)));
  const cardWidth = (availableWidth - gap * (columns - 1)) / columns;

  const applyEvents = useCallback((data: RssEvent[]) => {
    // Merge feed/admin events with the statewide calendar without overwriting
    // either source. Matching statewide rows contribute date-range metadata to
    // the dynamic copy; ambiguous same-title events at different venues stay separate.
    const dynamicEvents = data.map((event) => ({ ...event }));
    const sportsEvents = getSportsScheduleEvents().filter((e) => !isPastEvent(e)).map((event) => ({ ...event }));
    const dynamicByExactKey = new Map<string, RssEvent>();
    const unlocatedDynamicByLooseKey = new Map<string, RssEvent[]>();
    for (const event of dynamicEvents) {
      const exactKey = normalizeEventKey(event.title, event.pubDate, event.city);
      if (!dynamicByExactKey.has(exactKey)) dynamicByExactKey.set(exactKey, event);
      if (!event.city) {
        const looseKey = looseEventKey(event.title, event.pubDate);
        unlocatedDynamicByLooseKey.set(looseKey, [...(unlocatedDynamicByLooseKey.get(looseKey) ?? []), event]);
      }
    }

    const statewideEvents = getStatewideEvents();
    const statewideLooseCounts = new Map<string, number>();
    for (const event of statewideEvents) {
      const looseKey = looseEventKey(event.title, event.pubDate);
      statewideLooseCounts.set(looseKey, (statewideLooseCounts.get(looseKey) ?? 0) + 1);
    }
    const dynamicSignatures = new Map(dynamicEvents.map((event) => [event, eventMatchSignature(event)]));
    const statewideSignatures = new Map(statewideEvents.map((event) => [event, eventMatchSignature(event)]));

    const seenStatewide = new Set<string>();
    const statewide: RssEvent[] = [];
    for (const event of statewideEvents) {
      const exactKey = normalizeEventKey(event.title, event.pubDate, event.city);
      const looseKey = looseEventKey(event.title, event.pubDate);
      let match = dynamicByExactKey.get(exactKey);
      if (!match && statewideLooseCounts.get(looseKey) === 1) {
        const candidates = unlocatedDynamicByLooseKey.get(looseKey) ?? [];
        if (candidates.length === 1) match = candidates[0];
      }
      // Adjacent same-name curated rows can be distinct games or performances,
      // so neither one is safe to use as a date-correction authority.
      if (!match && !hasAdjacentStatewideTitle(statewideEvents, event)) {
        const correctionCandidates = dynamicEvents.filter((candidate) => curatedDateCorrection(candidate, event));
        if (correctionCandidates.length === 1) match = correctionCandidates[0];
      }
      if (!match) {
        let bestScore = 0;
        const statewideSignature = statewideSignatures.get(event)!;
        for (const candidate of dynamicEvents) {
          const score = crossSourceEventScore(candidate, event, dynamicSignatures.get(candidate)!, statewideSignature, (statewideLooseCounts.get(looseKey) ?? 0) > 1);
          if (score > bestScore) {
            bestScore = score;
            match = candidate;
          }
        }
      }
      if (match) {
        // Curated statewide rows are date-checked; use them to repair adjacent-day
        // date typos in date-only admin/RSS rows.
        if (curatedDateCorrection(match, event)) match.pubDate = curatedDateKey(event) ?? match.pubDate;
        if (!match.endDate && event.endDate) match.endDate = event.endDate;
        if (!match.displayDate && event.displayDate) match.displayDate = event.displayDate;
        if (!match.city && event.city) match.city = event.city;
        if (!match.eventType && event.eventType) match.eventType = event.eventType;
        if (!match.sport && event.sport) match.sport = event.sport;
        continue;
      }
      if (seenStatewide.has(exactKey)) continue;
      seenStatewide.add(exactKey);
      statewide.push(event);
    }
    setItems([...dynamicEvents, ...sportsEvents, ...statewide].filter((e) => !isPastEvent(e)).sort(compareByTime));
  }, []);

  const load = useCallback(async () => {
    setError(null);
    try {
      applyEvents(await getEvents());
      // Automatic event notifications disabled - only admin can manually trigger push notifications
      // void scheduleEventNotifications(upcoming, auth.profile?.city ?? '', auth.profile?.pushPreferences);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Unable to load events');
    }
  }, [applyEvents]);

  useEffect(() => subscribeAppState((state) => applyEvents(state.events)), [applyEvents]);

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

  // Re-filter when the screen gains focus to remove any events that have
  // become stale while the user was away.
  useFocusEffect(
    useCallback(() => {
      setItems((prev) => prev.filter((e) => !isPastEvent(e)).sort(compareByTime));
    }, []),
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
    await load();
    setRefreshing(false);
  }

  function openLink(url: string | null | undefined) {
    if (!url) return;
    openExternal(url);
  }

  function callPhone(phone: string) {
    void Linking.openURL(Platform.select({ default: `tel:${phone.replace(/[^\d+]/g, '')}` }) ?? '');
  }

  const cityOptions = useMemo(() => {
    const counts = new Map<string, number>();
    for (const e of items) {
      const city = e.city?.trim();
      if (city) counts.set(city, (counts.get(city) ?? 0) + 1);
    }
    return Array.from(counts.entries())
      .sort((a, b) => a[0].localeCompare(b[0]))
      .map(([value, count]) => ({ value, label: value, count }));
  }, [items]);

  const sportOptions = useMemo(() => {
    const counts = new Map<string, number>();
    for (const e of items) {
      const sport = e.sport?.trim();
      if (sport) counts.set(sport, (counts.get(sport) ?? 0) + 1);
    }
    return Array.from(counts.entries())
      .sort((a, b) => a[0].localeCompare(b[0]))
      .map(([value, count]) => ({ value, label: value, count }));
  }, [items]);

  const typeOptions = useMemo(() => {
    const counts = new Map<string, number>();
    for (const e of items) {
      const type = e.eventType?.trim();
      if (type) counts.set(type, (counts.get(type) ?? 0) + 1);
    }
    return Array.from(counts.entries())
      .sort((a, b) => a[0].localeCompare(b[0]))
      .map(([value, count]) => ({ value, label: value, count }));
  }, [items]);

  const filteredItems = useMemo(() => {
    let filtered = items.filter((e) => {
      if (cityFilter && (e.city ?? '').trim().toLowerCase() !== cityFilter.toLowerCase()) return false;
      if (sportFilter && (e.sport ?? '').trim().toLowerCase() !== sportFilter.toLowerCase()) return false;
      if (typeFilter && (e.eventType ?? '').trim().toLowerCase() !== typeFilter.toLowerCase()) return false;
      if (searchTerm.trim() && searchScore([e.title, e.description, e.city, e.sport, e.eventType, e.sourceName], searchTerm) === null) return false;
      return true;
    });
    
    // Apply view mode filter
    filtered = filterByViewMode(filtered, viewMode);
    
    return filtered;
  }, [items, cityFilter, sportFilter, typeFilter, viewMode, searchTerm]);

  const hasActiveFilters = !!(cityFilter || sportFilter || typeFilter);
  const activeFilterCount = (cityFilter ? 1 : 0) + (sportFilter ? 1 : 0) + (typeFilter ? 1 : 0);

  const header = useMemo(
    () => (
      <View style={{ gap: 14, paddingBottom: 12 }}>
        <BrandHeader subtitle="Events · local, statewide & Arizona sports" />
        <GlassCard>
          <View style={{ flexDirection: 'row', alignItems: 'stretch', gap: 8, marginBottom: 10 }}>
            <View style={{ flex: 1, minWidth: 0 }}>
              <FieldInput
                placeholder="Search events…"
                value={search}
                onChangeText={(text) => { setSearch(text); setSearchTerm(text); }}
                onSubmitEditing={() => setSearchTerm(search.trim())}
                returnKeyType="search"
                autoCorrect={false}
                autoCapitalize="none"
              />
            </View>
            <AppButton variant="primary" onPress={() => setSearchTerm(search.trim())}>Search</AppButton>
          </View>
          <View style={{ flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between', gap: 8 }}>
            <SectionTitle
              title="Filter events"
              subtitle={activeFilterCount > 0 ? `${activeFilterCount} filter${activeFilterCount === 1 ? '' : 's'} active` : 'Narrow down the list'}
            />
            <AppButton variant={filtersOpen ? 'primary' : 'secondary'} onPress={() => setFiltersOpen((v) => !v)}>
              {filtersOpen ? 'Done' : 'Filters'}
            </AppButton>
          </View>
          {/* 2x2 grid: a single wrapping row squeezed the buttons at larger
              text scales and covered the Month label. */}
          <View style={{ flexDirection: 'row', gap: 8, flexWrap: 'wrap' }}>
            {(['all', 'day', 'week', 'month'] as ViewMode[]).map((mode) => (
              <AppButton
                key={mode}
                variant={viewMode === mode ? 'primary' : 'secondary'}
                onPress={() => setViewMode(mode)}
                style={{ flexBasis: '45%', flexGrow: 1 }}
              >
                {mode.charAt(0).toUpperCase() + mode.slice(1)}
              </AppButton>
            ))}
          </View>
          {filtersOpen ? (
            <View style={{ gap: 10 }}>
              <SimpleListPicker
                entries={cityOptions}
                selected={cityFilter}
                onSelect={setCityFilter}
                label="City"
                itemNoun="event"
                allLabel="All cities"
              />
              <SimpleListPicker
                entries={sportOptions}
                selected={sportFilter}
                onSelect={setSportFilter}
                label="Sport"
                itemNoun="event"
                allLabel="All sports"
              />
              <SimpleListPicker
                entries={typeOptions}
                selected={typeFilter}
                onSelect={setTypeFilter}
                label="Event type"
                itemNoun="event"
                allLabel="All event types"
              />
              {hasActiveFilters ? (
                <AppButton
                  variant="ghost"
                  onPress={() => {
                    setCityFilter('');
                    setSportFilter('');
                    setTypeFilter('');
                  }}
                >
                  Clear filters
                </AppButton>
              ) : null}
            </View>
          ) : null}
        </GlassCard>
      </View>
    ),
    [cityOptions, sportOptions, typeOptions, cityFilter, sportFilter, typeFilter, hasActiveFilters, activeFilterCount, viewMode, filtersOpen, search],
  );

  const renderItem = useCallback(
    ({ item }: { item: RssEvent }) => {
      return (
        <View style={{ width: cardWidth, marginBottom: gap }}>
          <View style={{ borderRadius: 16, backgroundColor: colors.panel, borderWidth: 1, borderColor: colors.border, overflow: 'hidden' }}>
            {item.imageUrl ? (
              <Image
                source={{ uri: item.imageUrl }}
                style={{ width: '100%', height: cardWidth * 0.56, backgroundColor: colors.subtle }}
                resizeMode="cover"
                accessibilityLabel={item.title}
              />
            ) : null}
            <View style={{ padding: 16, gap: 10 }}>
              <Text style={{ color: colors.ink, fontWeight: '700', fontSize: 16 * effectiveScale }} allowFontScaling={false}>
                {item.title}
              </Text>
              {item.pubDate ? (
                <Text style={{ color: colors.brand, fontWeight: '600', fontSize: 14 * effectiveScale }} allowFontScaling={false}>
                  {formatEventDateLabel(item)}
                </Text>
              ) : null}
              <View style={{ flexDirection: 'row', gap: 6, flexWrap: 'wrap' }}>
                {item.city ? <Pill tone="neutral">{item.city}</Pill> : null}
                {item.eventType ? <Pill tone="neutral">{item.eventType}</Pill> : null}
                {item.sport ? <Pill tone="neutral">{item.sport}</Pill> : null}
              </View>
              {item.description ? (
                <LinkifiedText
                  text={item.description}
                  style={{ color: colors.muted, lineHeight: 20 * effectiveScale, fontSize: 14 * effectiveScale }}
                  linkStyle={{ fontWeight: '600' }}
                  allowFontScaling={false}
                />
              ) : null}
              {item.phone ? (
                <Text
                  onPress={() => callPhone(item.phone!)}
                  accessibilityRole="link"
                  accessibilityLabel={`Call ${item.phone}`}
                  accessibilityHint="Opens your phone app"
                  style={{ color: colors.brand, fontWeight: '600', fontSize: 14 * effectiveScale, textDecorationLine: 'underline' }}
                  allowFontScaling={false}
                >
                  📞 {formatPhoneForDisplay(item.phone)}
                </Text>
              ) : null}
              {item.link ? (
                <Text
                  onPress={() => openLink(item.link)}
                  accessibilityRole="link"
                  accessibilityLabel={`Open event details for ${item.title}`}
                  accessibilityHint={`Opens ${item.link}`}
                  style={{ color: colors.brand, fontWeight: '600', fontSize: 14 * effectiveScale, textDecorationLine: 'underline' }}
                  allowFontScaling={false}
                >
                  {eventLinkLabel(item.link)}
                </Text>
              ) : null}
            </View>
          </View>
        </View>
      );
    },
    [cardWidth, colors.panel, colors.border, colors.ink, colors.muted, colors.subtle, colors.brand, effectiveScale, gap],
  );

  return (
    <Screen>
      {loading ? <Spinner /> : null}
      {error ? <Banner tone="error">{error}</Banner> : null}
      {!loading && filteredItems.length === 0 ? (
        <Banner tone="info">
          {hasActiveFilters || viewMode !== 'all' 
            ? 'No events match your filters.' 
            : 'No upcoming events. Pull down to refresh.'}
        </Banner>
      ) : null}
      <FlatList
        ref={listRef}
        data={filteredItems}
        key={columns}
        numColumns={columns}
        renderItem={renderItem}
        keyExtractor={(item) => item.id}
        contentContainerStyle={{ paddingBottom: 32, paddingTop: 4 }}
        columnWrapperStyle={columns > 1 ? { gap } : undefined}
        initialNumToRender={8}
        maxToRenderPerBatch={8}
        windowSize={7}
        updateCellsBatchingPeriod={30}
        removeClippedSubviews={Platform.OS !== 'web'}
        refreshControl={<RefreshControl refreshing={refreshing} onRefresh={() => void onRefresh()} />}
        ListHeaderComponent={header}
        onScroll={(e) => setShowScrollTop(e.nativeEvent.contentOffset.y > 400)}
        scrollEventThrottle={200}
      />
      <ScrollToTopButton
        visible={showScrollTop}
        onPress={() => listRef.current?.scrollToOffset({ offset: 0, animated: true })}
      />
    </Screen>
  );
}
