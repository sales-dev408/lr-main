const DATE_ONLY_RE = /^(\d{4})-(\d{2})-(\d{2})$/;

export function parseLocalDate(input: string): Date {
  const dateOnly = DATE_ONLY_RE.exec(input.trim());
  if (dateOnly) {
    return new Date(Number(dateOnly[1]), Number(dateOnly[2]) - 1, Number(dateOnly[3]));
  }
  return new Date(input);
}

export function dateOnlyString(value: Date): string {
  const pad = (n: number) => String(n).padStart(2, '0');
  return `${value.getFullYear()}-${pad(value.getMonth() + 1)}-${pad(value.getDate())}`;
}

export function formatDateTime(input: string | null | undefined): string {
  if (!input) return '—';
  const value = parseLocalDate(input);
  if (Number.isNaN(value.getTime())) return input;
  return value.toLocaleString();
}

export function formatDay(input: string): string {
  const value = parseLocalDate(input);
  if (Number.isNaN(value.getTime())) return input;
  return value.toLocaleDateString(undefined, { month: 'short', day: 'numeric' });
}

export function formatCurrency(input: number): string {
  return new Intl.NumberFormat(undefined, { style: 'currency', currency: 'USD' }).format(input);
}

export function parseJsonSafely(text: string): unknown {
  try {
    return JSON.parse(text);
  } catch {
    return null;
  }
}
