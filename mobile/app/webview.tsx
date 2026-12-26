import { createElement, useState } from 'react';
import { ActivityIndicator, Linking, Platform, Pressable, Text, View } from 'react-native';
import { useLocalSearchParams, useRouter } from 'expo-router';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import type { WebViewProps } from 'react-native-webview';
import { useThemeColors } from '@/lib/useThemeColors';
import { useDynamicType } from '@/lib/dynamicType';

type WebViewModule = typeof import('react-native-webview');
type NativeWebViewComponent = WebViewModule['WebView'];

let nativeWebView: NativeWebViewComponent | null | undefined;

function getNativeWebView(): NativeWebViewComponent | null {
  if (Platform.OS === 'web') return null;
  if (nativeWebView === undefined) {
    // The in-app browser is rare; keep its native module off app startup.
    // eslint-disable-next-line @typescript-eslint/no-require-imports
    nativeWebView = (require('react-native-webview') as WebViewModule).WebView;
  }
  return nativeWebView;
}

function LazyNativeWebView(props: WebViewProps) {
  const component = getNativeWebView();
  return component ? createElement(component, props) : null;
}

function hostOf(url: string): string {
  try {
    return new URL(url).host.replace(/^www\./, '');
  } catch {
    return url;
  }
}

// In-app browser: every external link in the app pushes here so users never
// leave for the system browser (directions, tel:, and mailto: are the only
// exceptions — handled by lib/links.ts helpers).
export default function WebViewScreen() {
  const colors = useThemeColors();
  const { effectiveScale } = useDynamicType();
  const router = useRouter();
  const insets = useSafeAreaInsets();
  const params = useLocalSearchParams<{ url?: string; title?: string }>();
  const url = typeof params.url === 'string' ? params.url : '';
  const title = (typeof params.title === 'string' && params.title.trim()) || hostOf(url);
  const [loading, setLoading] = useState(true);
  const [failed, setFailed] = useState(false);
  if (Platform.OS === 'web') {
    return (
      <View style={{ flex: 1, backgroundColor: colors.bg, alignItems: 'center', justifyContent: 'center', gap: 16, padding: 24 }}>
        <Text style={{ color: colors.ink, fontSize: 16 * effectiveScale, fontWeight: '700', textAlign: 'center' }} allowFontScaling={false}>
          {title}
        </Text>
        <Text style={{ color: colors.muted, fontSize: 13 * effectiveScale, textAlign: 'center' }} allowFontScaling={false}>
          {url}
        </Text>
        <Pressable
          onPress={() => {
            if (url) window.open(url, '_blank', 'noopener,noreferrer');
            router.back();
          }}
          accessibilityRole="button"
          style={{ backgroundColor: colors.brand, borderRadius: 14, paddingHorizontal: 20, paddingVertical: 12 }}
        >
          <Text style={{ color: '#fff', fontWeight: '700', fontSize: 14 * effectiveScale }} allowFontScaling={false}>
            Open link
          </Text>
        </Pressable>
        <Pressable onPress={() => router.back()} accessibilityRole="button" style={{ padding: 8 }}>
          <Text style={{ color: colors.brand, fontSize: 14 * effectiveScale, fontWeight: '600' }} allowFontScaling={false}>
            Go back
          </Text>
        </Pressable>
      </View>
    );
  }

  return (
    <View style={{ flex: 1, backgroundColor: colors.bg }}>
      {/* Minimal browser chrome — back, page title, and a fallback for pages
          that refuse to render in an embedded webview. */}
      <View
        style={{
          flexDirection: 'row',
          alignItems: 'center',
          gap: 8,
          paddingTop: insets.top + 8,
          paddingBottom: 8,
          paddingHorizontal: 8,
          borderBottomWidth: 1,
          borderBottomColor: colors.border,
          backgroundColor: colors.panel,
        }}
      >
        <Pressable
          onPress={() => router.back()}
          accessibilityRole="button"
          accessibilityLabel="Close browser"
          style={{ paddingHorizontal: 12, paddingVertical: 8 }}
        >
          <Text style={{ color: colors.brand, fontSize: 22 * effectiveScale, fontWeight: '700' }} allowFontScaling={false}>
            ‹
          </Text>
        </Pressable>
        <View style={{ flex: 1 }}>
          <Text
            numberOfLines={1}
            style={{ color: colors.ink, fontSize: 15 * effectiveScale, fontWeight: '700' }}
            allowFontScaling={false}
          >
            {title}
          </Text>
          <Text numberOfLines={1} style={{ color: colors.subtle, fontSize: 11 * effectiveScale }} allowFontScaling={false}>
            {hostOf(url)}
          </Text>
        </View>
        <Pressable
          onPress={() => url && void Linking.openURL(url)}
          accessibilityRole="button"
          accessibilityLabel="Open in system browser"
          style={{ paddingHorizontal: 12, paddingVertical: 8 }}
        >
          <Text style={{ color: colors.subtle, fontSize: 18 * effectiveScale }} allowFontScaling={false}>
            ↗
          </Text>
        </Pressable>
      </View>

      {url ? (
        <LazyNativeWebView
          source={{ uri: url }}
          style={{ flex: 1 }}
          // target=_blank navigations stay inside this webview so nothing
          // jumps out to the system browser mid-flow (e.g. ticket checkout).
          setSupportMultipleWindows={false}
          onLoadStart={() => {
            setLoading(true);
            setFailed(false);
          }}
          onLoadEnd={() => setLoading(false)}
          onError={() => {
            setLoading(false);
            setFailed(true);
          }}
        />
      ) : (
        <View style={{ flex: 1, alignItems: 'center', justifyContent: 'center', padding: 24 }}>
          <Text style={{ color: colors.muted, fontSize: 14 * effectiveScale }} allowFontScaling={false}>
            No link provided.
          </Text>
        </View>
      )}

      {loading && url ? (
        <View style={{ position: 'absolute', top: '45%', left: 0, right: 0, alignItems: 'center' }}>
          <ActivityIndicator color={colors.brand} />
        </View>
      ) : null}

      {failed ? (
        <View style={{ position: 'absolute', bottom: insets.bottom + 24, left: 24, right: 24, alignItems: 'center' }}>
          <Text style={{ color: colors.muted, fontSize: 13 * effectiveScale, textAlign: 'center' }} allowFontScaling={false}>
            This page could not load in the in-app browser.
          </Text>
          <Pressable onPress={() => url && void Linking.openURL(url)} accessibilityRole="button" style={{ marginTop: 8, padding: 8 }}>
            <Text style={{ color: colors.brand, fontSize: 14 * effectiveScale, fontWeight: '700' }} allowFontScaling={false}>
              Open in system browser ↗
            </Text>
          </Pressable>
        </View>
      ) : null}
    </View>
  );
}
