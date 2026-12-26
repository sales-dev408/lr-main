import AsyncStorage from '@react-native-async-storage/async-storage';
import * as SecureStore from 'expo-secure-store';

// Only credentials and redemption material belong in the keychain/keystore.
// Large snapshots and preferences were previously stored there too, which made
// every cold start perform several slow secure-storage reads (including a
// multi-hundred-KB app snapshot parse). Non-sensitive values now use
// AsyncStorage and are migrated out of SecureStore lazily for existing users.
const SECURE_KEYS = new Set([
  'lr.mobile.admin',
  'lr.mobile.passes',
  'lr.mobile.pushToken',
]);

const FAST_MIGRATION_KEY = 'lr.mobile.fastStorageMigrated';
const LEGACY_FAST_KEYS = [
  'lr.mobile.allstar.favorites',
  'lr.mobile.allstar.schedule',
  'lr.mobile.app.data',
  'lr.mobile.colorScheme',
  'lr.mobile.favorites',
  'lr.mobile.legalAccepted',
  'lr.mobile.localStats',
  'lr.mobile.nbaAllStar',
  'lr.mobile.publishedContent.data',
  'lr.mobile.publishedContent.version',
  'lr.mobile.sports_favorites',
  'lr.mobile.textScale',
];
let fastMigration: Promise<void> | null = null;

function usesSecureStorage(key: string): boolean {
  return SECURE_KEYS.has(key) || key.startsWith('lr.mobile.scache.');
}

async function readSecure(key: string): Promise<string | null> {
  try {
    const secure = await SecureStore.getItemAsync(key);
    if (secure !== null) return secure;
  } catch {
    // Fall through to the compatibility copy below.
  }
  return AsyncStorage.getItem(key);
}

async function writeSecure(key: string, value: string): Promise<void> {
  try {
    await SecureStore.setItemAsync(key, value);
    await AsyncStorage.removeItem(key);
  } catch {
    await AsyncStorage.setItem(key, value);
  }
}

async function migrateFastStorage(): Promise<void> {
  if (fastMigration) return fastMigration;
  fastMigration = (async () => {
    try {
      if ((await AsyncStorage.getItem(FAST_MIGRATION_KEY)) === '1') return;
      await Promise.all(
        LEGACY_FAST_KEYS.map(async (key) => {
          if ((await AsyncStorage.getItem(key)) !== null) return;
          try {
            const legacy = await SecureStore.getItemAsync(key);
            if (legacy !== null) {
              await AsyncStorage.setItem(key, legacy);
              await SecureStore.deleteItemAsync(key).catch(() => undefined);
            }
          } catch {
            // SecureStore is unavailable on some platforms.
          }
        }),
      );
      await AsyncStorage.setItem(FAST_MIGRATION_KEY, '1');
    } finally {
      fastMigration = null;
    }
  })();
  return fastMigration;
}

async function readFast(key: string): Promise<string | null> {
  const fast = await AsyncStorage.getItem(key);
  if (fast !== null) return fast;

  // One-time migration for installs that stored non-sensitive values in
  // SecureStore before the fast/secure split. The completion marker avoids a
  // permanent secure-storage read for every unset preference on every launch.
  await migrateFastStorage();
  return AsyncStorage.getItem(key);
}

export async function getItem(key: string): Promise<string | null> {
  return usesSecureStorage(key) ? readSecure(key) : readFast(key);
}

export async function setItem(key: string, value: string): Promise<void> {
  if (usesSecureStorage(key)) {
    await writeSecure(key, value);
    return;
  }
  await AsyncStorage.setItem(key, value);
}

export async function removeItem(key: string): Promise<void> {
  await AsyncStorage.removeItem(key);
  try {
    await SecureStore.deleteItemAsync(key);
  } catch {
    // Already removed from fast storage; SecureStore may be unavailable.
  }
}
