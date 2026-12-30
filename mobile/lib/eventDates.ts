export const DATE_ONLY_RE = /^(\d{4})-(\d{2})-(\d{2})$/;

export function parseEventDate(value: string): Date {
  const dateOnly = DATE_ONLY_RE.exec(value.trim());
  if (dateOnly) {
    return new Date(Number(dateOnly[1]), Number(dateOnly[2]) - 1, Number(dateOnly[3]));
  }
  return new Date(value);
}

export function endOfEventDate(value: string): Date {
  const date = parseEventDate(value);
  date.setHours(23, 59, 59, 999);
  return date;
}
