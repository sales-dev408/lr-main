export const DATE_ONLY_RE = /^(\d{4})-(\d{2})-(\d{2})$/;
const LOCAL_DATE_TIME_RE = /^(\d{4})-(\d{2})-(\d{2})T(\d{2}):(\d{2})(?::(\d{2})(?:\.(\d{1,3}))?)?$/;

export const PHOENIX_TIME_ZONE = 'America/Phoenix';
const PHOENIX_OFFSET_MS = 7 * 60 * 60 * 1000;

function phoenixDateTime(
  year: number,
  monthIndex: number,
  day: number,
  hour = 0,
  minute = 0,
  second = 0,
  millisecond = 0,
): Date {
  return new Date(Date.UTC(year, monthIndex, day, hour + 7, minute, second, millisecond));
}

export function parseEventDate(value: string): Date {
  const trimmed = value.trim();
  const dateOnly = DATE_ONLY_RE.exec(trimmed);
  if (dateOnly) {
    return phoenixDateTime(Number(dateOnly[1]), Number(dateOnly[2]) - 1, Number(dateOnly[3]));
  }
  const localDateTime = LOCAL_DATE_TIME_RE.exec(trimmed);
  if (localDateTime) {
    return phoenixDateTime(
      Number(localDateTime[1]),
      Number(localDateTime[2]) - 1,
      Number(localDateTime[3]),
      Number(localDateTime[4]),
      Number(localDateTime[5]),
      Number(localDateTime[6] ?? 0),
      Number((localDateTime[7] ?? '.0').slice(1).padEnd(3, '0')),
    );
  }
  return new Date(trimmed);
}

export function endOfEventDate(value: string): Date {
  const dateOnly = DATE_ONLY_RE.exec(value.trim());
  if (dateOnly) {
    return phoenixDateTime(Number(dateOnly[1]), Number(dateOnly[2]) - 1, Number(dateOnly[3]), 23, 59, 59, 999);
  }
  return parseEventDate(value);
}

export function phoenixDateKey(value: string | Date): string {
  if (typeof value === 'string' && DATE_ONLY_RE.test(value.trim())) return value.trim().slice(0, 10);
  const date = typeof value === 'string' ? parseEventDate(value) : value;
  if (Number.isNaN(date.getTime())) return '';
  return new Date(date.getTime() - PHOENIX_OFFSET_MS).toISOString().slice(0, 10);
}

export function addDateOnlyDays(value: string, days: number): string {
  const [year, month, day] = value.split('-').map(Number);
  return new Date(Date.UTC(year, month - 1, day + days)).toISOString().slice(0, 10);
}

export function nextPhoenixMonthDateKey(value: string): string {
  const [year, month] = value.split('-').map(Number);
  return new Date(Date.UTC(year, month, 1)).toISOString().slice(0, 10);
}

export function dateOnlyWeekday(value: string): number {
  const [year, month, day] = value.split('-').map(Number);
  return new Date(Date.UTC(year, month - 1, day)).getUTCDay();
}
