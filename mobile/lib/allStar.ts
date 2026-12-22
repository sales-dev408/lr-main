// NBA All-Star 2027 · Phoenix — curated event data for the All-Star tab.
// Static content, same pattern as lib/azEvents.ts — no API needed.

export type AllStarDay = 'fri' | 'sat' | 'sun';

export type AllStarVenueKey = 'convention-center' | 'hance-park' | 'arena';

export interface AllStarVenue {
  key: AllStarVenueKey;
  name: string;
  address: string;
  latitude: number;
  longitude: number;
}

export interface AllStarEvent {
  id: string;
  name: string;
  /** Days this event appears on the schedule. */
  days: AllStarDay[];
  /** Display time per day (e.g. gates/tip-off), optional. */
  times?: Partial<Record<AllStarDay, string>>;
  /** Sort position within a day. */
  order?: Partial<Record<AllStarDay, number>>;
  dateLabel: string;
  venueKey: AllStarVenueKey;
  venueLabel?: string;
  description: string;
  features?: string;
  price?: string;
  note?: string;
  ticketsUrl: string;
}

export const ALL_STAR_WEEKEND_START = new Date('2027-02-19T00:00:00-07:00');
export const ALL_STAR_TICKETS_URL = 'https://nbaevents.nba.com/allstar2027#all-events';
export const ALL_STAR_VOTE_URL = 'https://vote.nba.com/';
export const NBA_NEWS_FEED_URL = 'https://www.espn.com/espn/rss/nba/news';

export const ALL_STAR_DAYS: { key: AllStarDay; label: string; title: string }[] = [
  { key: 'fri', label: 'Fri', title: 'Friday, February 19' },
  { key: 'sat', label: 'Sat', title: 'Saturday, February 20' },
  { key: 'sun', label: 'Sun', title: 'Sunday, February 21' },
];

export const ALL_STAR_VENUES: AllStarVenue[] = [
  {
    key: 'convention-center',
    name: 'Phoenix Convention Center',
    address: '100 N 3rd St, Phoenix, AZ 85004',
    latitude: 33.4484,
    longitude: -112.0719,
  },
  {
    key: 'hance-park',
    name: 'Margaret T. Hance Park',
    address: '67 W Culver St, Phoenix, AZ 85003',
    latitude: 33.4624,
    longitude: -112.0746,
  },
  {
    key: 'arena',
    name: 'Mortgage Matchup Center',
    address: '201 E Jefferson St, Phoenix, AZ 85004',
    latitude: 33.4457,
    longitude: -112.0712,
  },
];

export function venueFor(key: AllStarVenueKey): AllStarVenue {
  return ALL_STAR_VENUES.find((v) => v.key === key) ?? ALL_STAR_VENUES[0];
}

export const ALL_STAR_EVENTS: AllStarEvent[] = [
  {
    id: 'nba-house',
    name: 'NBA House',
    days: ['fri', 'sat', 'sun'],
    times: { fri: 'All day', sat: 'All day', sun: 'All day' },
    order: { fri: 0, sat: 0, sun: 0 },
    dateLabel: 'Fri, Feb 19 – Sun, Feb 21',
    venueKey: 'convention-center',
    description:
      'The league’s ultimate fan experience spans more than 300,000 square feet and brings basketball, culture and entertainment together through more than 40 interactive activations, more than 100 talent appearances, live panels and podcasts, exclusive merchandise and experiences celebrating the NBA’s deep connection to art, fashion, music and technology. Whether you’re a die-hard fan, a culture enthusiast or looking for a family-friendly day out, NBA House is your ticket to the ultimate All-Star experience!',
    price: 'Starting from $20/person',
    ticketsUrl: ALL_STAR_TICKETS_URL,
  },
  {
    id: 'music-festival',
    name: 'NBA All-Star Music Festival',
    days: ['fri', 'sat'],
    times: { fri: 'Gates open 4:00 PM', sat: 'Gates open 4:00 PM' },
    order: { fri: 3, sat: 3 },
    dateLabel: 'Fri, Feb 19 & Sat, Feb 20',
    venueKey: 'hance-park',
    description:
      'The NBA All-Star Music Festival brings live music and basketball culture together for two high-energy nights at Hance Park, featuring headlining performances, appearances by NBA players and legends, interactive experiences, local food trucks and more.',
    features: 'LIL WAYNE, THE FUGEES, KASKADE + more to be announced',
    price: 'Starting from $150/person',
    ticketsUrl: ALL_STAR_TICKETS_URL,
  },
  {
    id: 'celebrity-game',
    name: 'Ruffles NBA All-Star Celebrity Game',
    days: ['fri'],
    times: { fri: '4:30 PM MST' },
    order: { fri: 1 },
    dateLabel: 'Fri, Feb 19 · 4:30 PM MST',
    venueKey: 'convention-center',
    venueLabel: 'Phoenix Convention Center — NBA House',
    description:
      'The Ruffles NBA All-Star Celebrity Games bring together stars from sports, music and entertainment for a one-of-a-kind basketball showdown at NBA House.',
    price: 'Starting from $65/person',
    note: 'Each ticket also includes same-day access to the full NBA House experience.',
    ticketsUrl: ALL_STAR_TICKETS_URL,
  },
  {
    id: 'hbcu-classic',
    name: 'NBA HBCU Classic presented by AT&T',
    days: ['sat'],
    times: { sat: '11:30 AM MST' },
    order: { sat: 1 },
    dateLabel: 'Sat, Feb 20 · 11:30 AM MST',
    venueKey: 'convention-center',
    venueLabel: 'Phoenix Convention Center — Hardwood Central, NBA House',
    description:
      'Watch Howard University take on Tennessee State University in the NBA HBCU Classic presented by AT&T — a celebration of HBCU basketball and culture at Hardwood Central inside NBA House.',
    price: 'Starting from $50/person',
    note: 'Each ticket also includes same-day access to the full NBA House experience.',
    ticketsUrl: ALL_STAR_TICKETS_URL,
  },
  {
    id: 'rising-stars',
    name: 'Castrol NBA Rising Stars',
    days: ['fri'],
    times: { fri: '6:30 PM MST' },
    order: { fri: 2 },
    dateLabel: 'Fri, Feb 19 · 6:30 PM MST',
    venueKey: 'arena',
    description:
      "Castrol NBA Rising Stars showcases the league's top rookies and second-year players in a fast-paced mini-tournament. The next generation of NBA stars takes the court at Mortgage Matchup Center.",
    ticketsUrl: ALL_STAR_TICKETS_URL,
  },
  {
    id: 'allstar-game',
    name: '76th NBA All-Star Game',
    days: ['sun'],
    times: { sun: 'Evening' },
    order: { sun: 1 },
    dateLabel: 'Sun, Feb 21',
    venueKey: 'arena',
    description:
      "The weekend's main event — the 76th NBA All-Star Game brings the league's biggest stars to Mortgage Matchup Center in downtown Phoenix, steps from the 3rd St/Jefferson & Washington rail stations.",
    note: 'Tip-off time and broadcast details via NBA Events.',
    ticketsUrl: ALL_STAR_TICKETS_URL,
  },
];

/** Events happening on a given schedule day, sorted by their per-day order. */
export function eventsForDay(day: AllStarDay): AllStarEvent[] {
  return ALL_STAR_EVENTS.filter((e) => e.days.includes(day)).sort(
    (a, b) => (a.order?.[day] ?? 99) - (b.order?.[day] ?? 99),
  );
}

export function eventForId(id: string): AllStarEvent | undefined {
  return ALL_STAR_EVENTS.find((e) => e.id === id);
}
