import { SCHEDULE_DATA } from './scheduleData';

export type DayType = 'weekday' | 'saturday' | 'sunday';
export type Direction = 'eastbound' | 'westbound' | 'northbound' | 'southbound';
export type LineId = 'a' | 'b' | 'streetcar';

export type LineSchedule = { stations: string[]; trips: number[][] };

// The generated schedule already has exactly this shape. Reuse its arrays
// instead of copying thousands of timetable entries when the screen first
// loads; the data is treated as immutable throughout the app.
export const SCHEDULES = SCHEDULE_DATA as unknown as Record<
  LineId,
  Partial<Record<DayType, Partial<Record<Direction, LineSchedule>>>>
>;
