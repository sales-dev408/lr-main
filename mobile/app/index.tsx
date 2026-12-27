import { Redirect } from 'expo-router';
import { LoadingScreen } from '@/components/LoadingScreen';
import { useAppTheme } from '@/lib/appTheme';
import { useLegalAcceptance } from '@/lib/legalAcceptance';

export default function IndexScreen() {
  useAppTheme();
  const legal = useLegalAcceptance();

  if (legal.loading) {
    return <LoadingScreen />;
  }

  // First launch only: Terms / Privacy / EULA acceptance. Everything else in
  // the app works anonymously — authentication is opt-in from the sidebar.
  if (!legal.accepted) {
    return <Redirect href="/legal" />;
  }

  // Returning users go straight into the app. Requiring a tap on the splash
  // added a full user round-trip to every cold start without protecting any
  // loading work.
  return <Redirect href="/(tabs)" />;
}
