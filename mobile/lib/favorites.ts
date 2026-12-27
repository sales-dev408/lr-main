import { useCallback, useEffect, useSyncExternalStore } from 'react';
import { getItem, setItem } from './storage';

const KEY = 'lr.mobile.favorites';
const EMPTY_IDS: string[] = [];

let favoritesCache: string[] | null = null;
let pendingRead: Promise<string[]> | null = null;
const listeners = new Set<() => void>();

export async function getFavorites(): Promise<string[]> {
  const raw = await getItem(KEY);
  if (!raw) return [];
  try {
    const parsed = JSON.parse(raw);
    return Array.isArray(parsed) ? parsed.filter((id): id is string => typeof id === 'string') : [];
  } catch {
    return [];
  }
}

export async function saveFavorites(ids: string[]): Promise<void> {
  await setItem(KEY, JSON.stringify(ids));
}

function notify(): void {
  for (const listener of listeners) listener();
}

function loadFavorites(): Promise<string[]> {
  if (favoritesCache) return Promise.resolve(favoritesCache);
  if (pendingRead) return pendingRead;
  pendingRead = getFavorites()
    .then((ids) => {
      favoritesCache = ids;
      notify();
      return ids;
    })
    .finally(() => {
      pendingRead = null;
    });
  return pendingRead;
}

export async function toggleFavorite(id: string): Promise<boolean> {
  const current = await loadFavorites();
  const next = current.includes(id) ? current.filter((fav) => fav !== id) : [...current, id];
  favoritesCache = next;
  notify();
  await saveFavorites(next);
  return next.includes(id);
}

function subscribe(onStoreChange: () => void): () => void {
  listeners.add(onStoreChange);
  return () => listeners.delete(onStoreChange);
}

// Shared module store: a screen and its detail modal must not perform duplicate
// storage reads or drift out of sync when either one toggles a favorite.
export function useFavorites() {
  const favorites = useSyncExternalStore(
    subscribe,
    () => favoritesCache ?? EMPTY_IDS,
    () => EMPTY_IDS,
  );

  useEffect(() => {
    void loadFavorites().catch(() => undefined);
  }, []);

  const toggle = useCallback(async (id: string) => {
    await toggleFavorite(id);
  }, []);

  const isFavorite = useCallback(
    (id: string) => favorites.includes(id),
    [favorites],
  );

  return { favorites, loading: favoritesCache === null, toggle, isFavorite };
}
