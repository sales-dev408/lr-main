import { useEffect, type ReactNode } from 'react';
import { InteractionManager } from 'react-native';

const projectToken = process.env.EXPO_PUBLIC_POSTHOG_PROJECT_TOKEN;
const host = process.env.EXPO_PUBLIC_POSTHOG_HOST;

if (__DEV__ && !projectToken) {
  throw new Error(
    'EXPO_PUBLIC_POSTHOG_PROJECT_TOKEN variable required by PostHog is missing or un-configured, this causes events to be silently missed. This error stops appearing once EXPO_PUBLIC_POSTHOG_PROJECT_TOKEN is configured',
  );
}

if (__DEV__ && !host) {
  throw new Error(
    'EXPO_PUBLIC_POSTHOG_HOST variable required by PostHog is missing or un-configured, this causes events to be silently missed. This error stops appearing once EXPO_PUBLIC_POSTHOG_HOST is configured',
  );
}

type CaptureProperties = Record<string, unknown>;
type LogAttributes = Record<string, string | number | boolean>;
type PostHogClient = {
  capture: (event: string, properties?: CaptureProperties) => void;
  logger?: {
    info: (body: string, attributes?: LogAttributes) => void;
  };
};
type PostHogConstructor = new (token: string, options: Record<string, unknown>) => PostHogClient;

let client: PostHogClient | undefined;
let initStarted = false;
const queuedEvents: { event: string; properties?: CaptureProperties }[] = [];
const queuedLogs: { body: string; attributes?: LogAttributes }[] = [];

// Lightweight facade available immediately. Events captured during the first
// navigation are queued while the comparatively large analytics module loads
// after interactions instead of extending cold-start module evaluation.
export const posthog = {
  capture(event: string, properties?: CaptureProperties) {
    if (client) {
      client.capture(event, properties);
    } else if (projectToken && host) {
      queuedEvents.push({ event, properties });
    }
  },
  logger: {
    info(body: string, attributes?: LogAttributes) {
      if (client?.logger) {
        client.logger.info(body, attributes);
      } else if (projectToken && host) {
        queuedLogs.push({ body, attributes });
      }
    },
  },
};

function initializeClient() {
  if (!projectToken || !host || client) return;
  try {
    // eslint-disable-next-line @typescript-eslint/no-require-imports
    const mod = require('posthog-react-native') as unknown;
    const PostHog = ((mod as { default?: unknown }).default ?? mod) as PostHogConstructor;
    client = new PostHog(projectToken, {
      host,
      logs: {
        serviceName: 'light-rail-deals-mobile',
        environment: __DEV__ ? 'development' : 'production',
      },
      errorTracking: {
        autocapture: {
          uncaughtExceptions: true,
          unhandledRejections: true,
          console: [],
        },
      },
    });
    for (const item of queuedEvents.splice(0)) client.capture(item.event, item.properties);
    for (const item of queuedLogs.splice(0)) client.logger?.info(item.body, item.attributes);
  } catch {
    client = undefined;
    initStarted = false;
  }
}

function initializeAfterInteractions() {
  if (initStarted || !projectToken || !host) return;
  initStarted = true;
  InteractionManager.runAfterInteractions(initializeClient);
}

export function PostHogRoot({ children }: { children: ReactNode }) {
  useEffect(initializeAfterInteractions, []);
  return children;
}
