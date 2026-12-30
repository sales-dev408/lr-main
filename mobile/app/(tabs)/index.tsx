import { useEffect, useState } from 'react';
import { Image, ImageBackground, Pressable, ScrollView, Text, useWindowDimensions, View } from 'react-native';
import { Link, useRouter } from 'expo-router';
import { LinearGradient } from 'expo-linear-gradient';
import { AdBanner } from '@/components/AdBanner';
import { AppButton, Card, FieldInput, Screen, SectionTitle } from '@/components/Ui';
import { useThemeColors } from '@/lib/useThemeColors';
import { useDynamicType } from '@/lib/dynamicType';

import { listVendors, subscribeAppState } from '@/lib/api';
import { useFavorites } from '@/lib/favorites';
import { BusinessModal } from '@/components/BusinessModal';
import type { VendorListItem } from '@/lib/types';

function QuickAction({ label, href, emoji }: { label: string; href: `/${string}`; emoji: string }) {
  const colors = useThemeColors();
  const { effectiveScale } = useDynamicType();
  return (
    <Link href={href as never} asChild>
      <AppButton variant="secondary" style={{ width: '100%', minHeight: 62 * effectiveScale, justifyContent: 'center' }}>
        <Text style={{ fontSize: 18 * effectiveScale }} allowFontScaling={false}>
          {emoji} <Text style={{ color: colors.ink, fontWeight: '700', fontSize: 14 * effectiveScale }} allowFontScaling={false}>{label}</Text>
        </Text>
      </AppButton>
    </Link>
  );
}

export default function HomeScreen() {
  const { width } = useWindowDimensions();
  const { effectiveScale } = useDynamicType();
  const colors = useThemeColors();
  const router = useRouter();
  const { favorites } = useFavorites();
  const [searchQuery, setSearchQuery] = useState('');
  const [vendors, setVendors] = useState<VendorListItem[]>([]);
  const [selectedVendor, setSelectedVendor] = useState<VendorListItem | null>(null);

  useEffect(() => {
    let active = true;
    void listVendors().then((data) => {
      if (active) setVendors(data);
    }).catch(() => undefined);
    const unsubscribe = subscribeAppState((state) => {
      if (active) setVendors(state.vendors);
    });
    return () => {
      active = false;
      unsubscribe();
    };
  }, []);

  const favoriteVendors = vendors.filter((vendor) => favorites.includes(vendor.id)).slice(0, 3);
  const featuredVendors = vendors.filter((vendor) => vendor.boosted && !favorites.includes(vendor.id)).slice(0, 3);
  const personalizedVendors = [...favoriteVendors, ...featuredVendors].slice(0, 4);

  const greeting = 'Explore the Phoenix - Tempe - Mesa Light Rail System';

  const heroHeight = Math.min(280, Math.max(200, width * 0.55));

  function submitSearch() {
    const q = searchQuery.trim();
    router.push((q ? `/search?q=${encodeURIComponent(q)}` : '/search') as never);
  }

  return (
    <Screen>
      <ScrollView contentContainerStyle={{ gap: 18, paddingBottom: 32, paddingTop: 4 }}>
        <ImageBackground
          source={require('@/assets/images/phoenix-skyline.jpg')}
          style={{ height: heroHeight, borderRadius: 24, overflow: 'hidden', justifyContent: 'flex-end' }}
          imageStyle={{ borderRadius: 24 }}
          accessibilityLabel="Downtown Phoenix skyline at sunset"
        >
          <LinearGradient
            colors={['rgba(23, 20, 18, 0)', 'rgba(23, 20, 18, 0.45)']}
            start={{ x: 0.5, y: 0 }}
            end={{ x: 0.5, y: 1 }}
            style={{ flex: 1, justifyContent: 'flex-end', padding: 20, gap: 8 }}
          >
            <View style={{ flexDirection: 'row', alignItems: 'center', gap: 10 }}>
              <Image source={require('@/assets/images/logo.png')} style={{ width: 40, height: 40, borderRadius: 10, backgroundColor: '#fff' }} resizeMode="contain" />
              <Text style={{ color: '#fff', fontSize: 20 * effectiveScale, fontWeight: '800' }} allowFontScaling={false}>
                Light Rail Deals
              </Text>
            </View>
            <Text style={{ color: '#fff', fontSize: 24 * effectiveScale, fontWeight: '800' }} allowFontScaling={false}>
              {greeting}
            </Text>
          </LinearGradient>
        </ImageBackground>

        <Card>
          <SectionTitle title="Explore" subtitle="Dining, shopping, events, and more" />
          <View style={{ gap: 10 }}>
            <QuickAction label="All-Star 2027 Guide" emoji="🏀" href="/all-star" />
            <View style={{ flexDirection: 'row', gap: 10 }}>
              <View style={{ flex: 1 }}>
                <QuickAction label="Restaurants & Bars" emoji="🍽" href="/restaurants" />
              </View>
              <View style={{ flex: 1 }}>
                <QuickAction label="Shopping" emoji="🛍" href="/shopping" />
              </View>
            </View>
            <View style={{ flexDirection: 'row', gap: 10 }}>
              <View style={{ flex: 1 }}>
                <QuickAction label="Events" emoji="★" href="/events" />
              </View>
              <View style={{ flex: 1 }}>
                <QuickAction label="Hotels" emoji="🏨" href="/hotels" />
              </View>
            </View>
            <View style={{ flexDirection: 'row', gap: 10 }}>
              <View style={{ flex: 1 }}>
                <QuickAction label="Sports" emoji="🏀" href="/sports" />
              </View>
              <View style={{ flex: 1 }}>
                <QuickAction label="Train Times" emoji="⚡" href="/live" />
              </View>
            </View>
          </View>
        </Card>

        <Card>
          <SectionTitle title="Search everything" subtitle="Deals, businesses, events, places to stay, guides, and rail stops" />
          <View style={{ flexDirection: 'row', alignItems: 'stretch', gap: 8 }}>
            <View style={{ flex: 1, minWidth: 0 }}>
              <FieldInput
                placeholder="Search Light Rail Deals…"
                value={searchQuery}
                onChangeText={setSearchQuery}
                onSubmitEditing={submitSearch}
                returnKeyType="search"
                autoCorrect={false}
                autoCapitalize="none"
              />
            </View>
            <AppButton variant="primary" onPress={submitSearch}>
              Search
            </AppButton>
          </View>
        </Card>

        {personalizedVendors.length > 0 ? (
          <Card>
            <SectionTitle title="For you" subtitle={favoriteVendors.length ? 'Your favorite places and featured deals' : 'Featured deals near the rail'} />
            <View style={{ gap: 8 }}>
              {personalizedVendors.map((vendor) => (
                <Pressable
                  key={vendor.id}
                  onPress={() => setSelectedVendor(vendor)}
                  accessibilityRole="button"
                  accessibilityLabel={`Open ${vendor.name}`}
                  style={({ pressed }) => ({
                    borderRadius: 12,
                    borderWidth: 1,
                    borderColor: colors.border,
                    backgroundColor: pressed ? colors.brand + '12' : colors.panel,
                    padding: 12,
                  })}
                >
                  <Text style={{ color: colors.ink, fontSize: 15 * effectiveScale, fontWeight: '700' }} allowFontScaling={false}>
                    {favorites.includes(vendor.id) ? '♥ ' : '★ '}{vendor.name}
                  </Text>
                  <Text style={{ color: colors.muted, fontSize: 13 * effectiveScale, marginTop: 2 }} allowFontScaling={false}>
                    {[vendor.discount.label, vendor.station, vendor.city].filter(Boolean).join(' • ')}
                  </Text>
                </Pressable>
              ))}
            </View>
          </Card>
        ) : null}

        <Card>
          <SectionTitle title="NBA All-Star 2027" subtitle="Feb 19–21 · Downtown Phoenix" />
          <Text style={{ color: colors.muted, fontSize: 14 * effectiveScale, lineHeight: 20 * effectiveScale }} allowFontScaling={false}>
            Events, voting, tickets, your personal schedule, and NBA news — plan your Phoenix All-Star trip by rail.
          </Text>
          <View style={{ gap: 10, marginTop: 10 }}>
            <Link href={"/all-star" as never} asChild>
              <AppButton variant="secondary">🏀 All-Star 2027 guide</AppButton>
            </Link>
            <Link href="/restaurants" asChild>
              <AppButton variant="secondary">🍽 Game-day food & drinks</AppButton>
            </Link>
            <Link href="/hotels" asChild>
              <AppButton variant="secondary">🏨 Hotels near the rail</AppButton>
            </Link>
            <Link href="/live" asChild>
              <AppButton variant="secondary">⚡ Plan train times</AppButton>
            </Link>
          </View>
        </Card>

        <AdBanner slot={1} />

        <Card>
          <SectionTitle title="Around the Valley" subtitle="More guides and settings" />
          <View style={{ gap: 10 }}>
            <Link href="/apartments" asChild>
              <AppButton variant="secondary">Apartments near the rail</AppButton>
            </Link>
            <Link href="/events" asChild>
              <AppButton variant="secondary">Events across Arizona</AppButton>
            </Link>
            <Link href="/discover" asChild>
              <AppButton variant="secondary">Travel Articles</AppButton>
            </Link>
            <Link href={"/settings" as never} asChild>
              <AppButton variant="secondary">Settings</AppButton>
            </Link>
          </View>
        </Card>
      </ScrollView>
      <BusinessModal vendor={selectedVendor} onClose={() => setSelectedVendor(null)} />
    </Screen>
  );
}
