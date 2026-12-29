import { Redirect } from 'expo-router';

// Statewide events are merged into the main Events tab. Keep this route as a
// compatibility redirect for existing links and widgets.
export default function AzEventsRedirect() {
  return <Redirect href="/events" />;
}
