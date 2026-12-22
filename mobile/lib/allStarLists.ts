import { useCallback, useEffect, useState } from 'react';
import { getItem, setItem } from './storage';

// Two persisted lists for the All-Star tab: ♥ favorites and the personal
// "My Schedule" itinerary. Same AsyncStorage pattern as lib/favorites.ts.
const FAVORITES_KEY = 'lr.mobile.allstar.favorites';
const SCHEDULE_KEY = 'lr.mobile.allstar.schedule';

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

function useStoredIdList(key: string) {
  const [ids, setIds] = useState<string[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let mounted = true;
    readIds(key).then((data) => {
      if (mounted) {
        setIds(data);
        setLoading(false);
      }
    });
    return () => {
      mounted = false;
    };
  }, [key]);

  const toggle = useCallback(
    async (id: string) => {
      let added = false;
      setIds((prev) => {
        added = !prev.includes(id);
        const next = added ? [...prev, id] : prev.filter((x) => x !== id);
        void setItem(key, JSON.stringify(next));
        return next;
      });
      return added;
    },
    [key],
  );

  const has = useCallback((id: string) => ids.includes(id), [ids]);

  return { ids, loading, toggle, has };
}

export function useAllStarFavorites() {
  return useStoredIdList(FAVORITES_KEY);
}

export function useAllStarSchedule() {
  return useStoredIdList(SCHEDULE_KEY);
}
