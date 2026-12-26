import { useEffect } from 'react';
import { InteractionManager } from 'react-native';
import { Stack } from 'expo-router';
import { StatusBar } from 'expo-status-bar';
import { AdminProvider } from '@/lib/admin';
import { AppThemeProvider } from '@/lib/appTheme';
import { ColorSchemeProvider } from '@/lib/colorScheme';
import { LegalAcceptanceProvider } from '@/lib/legalAcceptance';
import { DynamicTypeProvider } from '@/lib/dynamicType';
import { getAppState, subscribeAppState } from '@/lib/api';
import { listenForNotifications } from '@/lib/notifications';
import { PostHogRoot } from '@/lib/posthog';

type NotificationsApi = typeof import('@/lib/notifications');
type WidgetFeedApi = typeof import('@/lib/widgetFeed');

export default function RootLayout() {
  // Mirror foreground pushes into the inbox as early as possible. Deferring
  // this listener would drop alerts that arrive during startup.
  useEffect(() => listenForNotifications(), []);

  // Push registration and widget writes are important but not first-frame
  // work. Loading those modules after the initial navigation transition keeps
  // the splash-to-home path small and responsive.
  useEffect(() => {
    let cancelled = false;
    const task = InteractionManager.runAfterInteractions(() => {
      if (cancelled) return;
      // eslint-disable-next-line @typescript-eslint/no-require-imports
      const notifications = require('@/lib/notifications') as NotificationsApi;
      void notifications.initPushNotifications();
    });
    return () => {
      cancelled = true;
      task.cancel();
    };
  }, []);

  // Warm the app-state snapshot once per launch. Directory screens share the
  // same in-memory/local snapshot; freshness is reconciled in the background.
  useEffect(() => {
    let cancelled = false;
    const syncWidget = (state: import('@/lib/types').AppState | null) => {
      InteractionManager.runAfterInteractions(() => {
        if (cancelled) return;
        // eslint-disable-next-line @typescript-eslint/no-require-imports
        const widgetFeed = require('@/lib/widgetFeed') as WidgetFeedApi;
        widgetFeed.syncWidgetItems(state);
      });
    };
    void getAppState().then(syncWidget);
    const unsubscribe = subscribeAppState(syncWidget);
    return () => {
      cancelled = true;
      unsubscribe();
    };
  }, []);
  return (
    <PostHogRoot>
      <ColorSchemeProvider>
          <AdminProvider>
          <AppThemeProvider>
            <LegalAcceptanceProvider>
              <DynamicTypeProvider>
                <StatusBar style="auto" />
                <Stack screenOptions={{ headerShown: false }}>
                <Stack.Screen name="index" />
                <Stack.Screen name="legal" />
                <Stack.Screen name="(tabs)" />
                <Stack.Screen name="admin/content" />
                <Stack.Screen name="admin/theme" />
                <Stack.Screen name="discount" />
                <Stack.Screen name="article" />
                <Stack.Screen name="webview" />
              </Stack>
              </DynamicTypeProvider>
            </LegalAcceptanceProvider>
          </AppThemeProvider>
          </AdminProvider>
      </ColorSchemeProvider>
    </PostHogRoot>
  );
}
