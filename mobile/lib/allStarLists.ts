import { useCallback, useEffect, useSyncExternalStore } from 'react';
import { getItem, setItem } from './storage';

// Two persisted lists for the All-Star tab: ♥ favorites and the personal
// "My Schedule" itinerary. They are shared module stores: rendering a dozen
// event cards must not perform a dozen independent storage reads, and a toggle
// in one card should update every other card immediately.
const FAVORITES_KEY = 'lr.mobile.allstar.favorites';
const SCHEDULE_KEY = 'lr.mobile.allstar.schedule';
const EMPTY_IDS: string[] = [];

const idCache = new Map<string, string[]>();
const pendingReads = new Map<string, Promise<string[]>>();
const listeners = new Map<string, Set<() => void>>();

async function readIds(key: string): Promise<string[]> {
  const raw = await getItem(key);
  if (!raw) return [];
  try {
    const parsed = JSON.parse(raw);
    return Array.isArray(parsed) ? parsed.filter((id): id is string => typeof id === 'string') : [];
  } catch {
    return [];
  }
}

function notify(key: string): void {
  for (const listener of listeners.get(key) ?? []) {
    listener();
  }
}

function loadIds(key: string): Promise<string[]> {
  const cached = idCache.get(key);
  if (cached) return Promise.resolve(cached);
  const pending = pendingReads.get(key);
  if (pending) return pending;

  const request = readIds(key).then((ids) => {
    idCache.set(key, ids);
    notify(key);
    return ids;
  }).finally(() => {
    pendingReads.delete(key);
  });
  pendingReads.set(key, request);
  return request;
}

function subscribe(key: string, onStoreChange: () => void): () => void {
  let keyListeners = listeners.get(key);
  if (!keyListeners) {
    keyListeners = new Set();
    listeners.set(key, keyListeners);
  }
  keyListeners.add(onStoreChange);
  return () => {
    keyListeners.delete(onStoreChange);
  };
}

function useStoredIdList(key: string) {
  const subscribeToKey = useCallback((onStoreChange: () => void) => subscribe(key, onStoreChange), [key]);
  const ids = useSyncExternalStore(
    subscribeToKey,
    () => idCache.get(key) ?? EMPTY_IDS,
    () => EMPTY_IDS,
  );

  useEffect(() => {
    void loadIds(key).catch(() => undefined);
  }, [key]);

  const toggle = useCallback(
    async (id: string) => {
      const current = await loadIds(key);
      const added = !current.includes(id);
      const next = added ? [...current, id] : current.filter((x) => x !== id);
      idCache.set(key, next);
      notify(key);
      void setItem(key, JSON.stringify(next));
      return added;
    },
    [key],
  );

  const has = useCallback((id: string) => ids.includes(id), [ids]);
  const loading = !idCache.has(key);

  return { ids, loading, toggle, has };
}

export function useAllStarFavorites() {
  return useStoredIdList(FAVORITES_KEY);
}

export function useAllStarSchedule() {
  return useStoredIdList(SCHEDULE_KEY);
}
