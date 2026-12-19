import { useMemo } from 'react';
import { Linking, Pressable, ScrollView, Text, View } from 'react-native';
import { Link } from 'expo-router';
import { AppButton, BrandHeader, Card, Screen, SectionTitle } from '@/components/Ui';
import {
  AZ_ADMISSION_COLORS,
  AZ_ADMISSION_LABELS,
  AZ_EVENT_MONTHS,
  azEventRange,
  type AzEvent,
} from '@/lib/azEvents';
import { useThemeColors } from '@/lib/useThemeColors';
import { useDynamicType } from '@/lib/dynamicType';

// The All-Star tab only exists while NBA All-Star mode is on (sidebar hides it
// otherwise), so it always renders the basketball calendar slice: the curated
// All-Star entries plus the February 2027 home stand around the weekend.
function isAllStarEvent(event: AzEvent, monthTitle: string): boolean {
  if (event.name.toLowerCase().includes('all-star') || event.category === 'Basketball') return true;
  return event.category === 'NBA' && monthTitle === 'February 2027';
}

interface AllStarSection {
  title: string;
  data: AzEvent[];
}

export default function AllStarScreen() {
  const colors = useThemeColors();
  const { effectiveScale } = useDynamicType();

  const sections = useMemo<AllStarSection[]>(() => {
    const today = new Date();
    today.setHours(0, 0, 0, 0);
    return AZ_EVENT_MONTHS.map((m) => ({
      title: m.month,
      data: m.events.filter((event) => {
        if (!isAllStarEvent(event, m.month)) return false;
        const range = azEventRange(event.date, m.month);
        return !range || range.end.getTime() >= today.getTime();
      }),
    })).filter((s) => s.data.length > 0);
  }, []);

  return (
    <Screen>
      <ScrollView contentContainerStyle={{ gap: 18, paddingBottom: 32, paddingTop: 4 }}>
        <BrandHeader subtitle="NBA All-Star" />

        <Card>
          <SectionTitle title="NBA All-Star 2027 · Phoenix" subtitle="Downtown Phoenix hosts the weekend" />
          <Text style={{ color: colors.muted, fontSize: 14 * effectiveScale, lineHeight: 20 * effectiveScale }} allowFontScaling={false}>
            All-Star Weekend runs Feb. 19–21 downtown, steps from the 3rd St/Jefferson &amp; Washington rail
            stations. Ride the light rail to the events, then find game-day food and a place to stay along the line.
          </Text>
        </Card>

        {sections.map((section) => (
          <Card key={section.title}>
            <SectionTitle title={section.title} />
            <View>
              {section.data.map((item, index) => (
                <Pressable
                  key={`${item.name}-${item.date}-${index}`}
                  onPress={() => void Linking.openURL(item.url)}
                  accessibilityRole="link"
                  accessibilityLabel={`${item.name} — open event website`}
                  style={({ pressed }) => ({
                    flexDirection: 'row',
                    gap: 10,
                    paddingVertical: 10,
                    borderBottomWidth: index === section.data.length - 1 ? 0 : 1,
                    borderBottomColor: colors.border,
                    opacity: pressed ? 0.6 : 1,
                  })}
                >
                  <View
                    style={{
                      width: 10,
                      height: 10,
                      borderRadius: 5,
                      marginTop: 4,
                      backgroundColor: AZ_ADMISSION_COLORS[item.admission],
                    }}
                    accessibilityLabel={AZ_ADMISSION_LABELS[item.admission]}
                  />
                  <View style={{ flex: 1, gap: 2 }}>
                    <Text style={{ color: colors.ink, fontWeight: '700', fontSize: 15 * effectiveScale }} allowFontScaling={false}>
                      {item.name}
                    </Text>
                    <Text style={{ color: colors.brand, fontWeight: '600', fontSize: 13 * effectiveScale }} allowFontScaling={false}>
                      {item.date}
                    </Text>
                    <Text style={{ color: colors.muted, fontSize: 13 * effectiveScale }} allowFontScaling={false}>
                      {item.location} · {item.category}
                    </Text>
                  </View>
                  <Text
                    style={{ color: colors.brand, fontWeight: '700', fontSize: 15 * effectiveScale, alignSelf: 'center' }}
                    allowFontScaling={false}
                  >
                    ↗
                  </Text>
                </Pressable>
              ))}
            </View>
          </Card>
        ))}

        <Card>
          <SectionTitle title="Plan your trip" subtitle="Everything along the rail for game weekend" />
          <View style={{ gap: 10 }}>
            <Link href="/restaurants" asChild>
              <AppButton variant="secondary">🍽 Game-day food &amp; drinks</AppButton>
            </Link>
            <Link href="/hotels" asChild>
              <AppButton variant="secondary">🏨 Hotels near the rail</AppButton>
            </Link>
            <Link href="/live" asChild>
              <AppButton variant="secondary">⚡ Plan train times</AppButton>
            </Link>
            <Link href="/sports" asChild>
              <AppButton variant="secondary">🏀 Suns schedule &amp; scores</AppButton>
            </Link>
            <Link href="/events" asChild>
              <AppButton variant="secondary">★ More events</AppButton>
            </Link>
          </View>
        </Card>
      </ScrollView>
    </Screen>
  );
}
