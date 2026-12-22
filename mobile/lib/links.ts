import { Linking, Platform } from 'react-native';
import { router } from 'expo-router';
import { posthog } from './posthog';

// External links open in the in-app webview screen instead of kicking the user
// out to the system browser. Directions (maps:/geo:) and tel:/mailto: are the
// only schemes that still leave the app — everything http(s) stays inside.
export function normalizeUrl(url: string): string {
  return /^https?:\/\//i.test(url) ? url : `https://${url}`;
}

export function openExternal(url: string, title?: string) {
  const normalized = normalizeUrl(url);
  posthog?.capture('webview_opened', { url: normalized, title: title ?? null });
  if (Platform.OS === 'web') {
    // The app itself lives in a browser tab on web — a new tab is the
    // equivalent of the in-app webview sheet on native.
    window.open(normalized, '_blank', 'noopener,noreferrer');
    return;
  }
  router.push({
    pathname: '/webview',
    params: { url: normalized, title: title ?? '' },
  } as never);
}

// Directions are the one case allowed to leave the app, per product decision.
export function openDirections(query: string) {
  void Linking.openURL(
    Platform.select({
      ios: `maps:?q=${encodeURIComponent(query)}`,
      android: `geo:0,0?q=${encodeURIComponent(query)}`,
      default: `https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(query)}`,
    }) ?? '',
  );
}
