import { useEffect, useState } from 'react';
import { Image, Pressable, ScrollView, useWindowDimensions } from 'react-native';
import { Card, SectionTitle } from '@/components/Ui';
import { listAds } from '@/lib/api';
import { openExternal } from '@/lib/links';
import { useThemeColors } from '@/lib/useThemeColors';
import { useDynamicType } from '@/lib/dynamicType';
import type { Ad } from '@/lib/types';

export function AdBanner({ slot, title = 'Sponsors' }: { slot?: number; title?: string }) {
  const colors = useThemeColors();
  const { width } = useWindowDimensions();
  const { effectiveScale } = useDynamicType();
  const [ads, setAds] = useState<Ad[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let mounted = true;
    listAds()
      .then((data) => {
        const active = data.filter((ad) => ad.active);
        const filtered = slot ? active.filter((ad) => ad.slot === slot).slice(0, 1) : active.slice(0, 5);
        if (mounted) setAds(filtered);
      })
      .catch(() => {
        // Ads are optional; fail silently so the home screen still loads.
      })
      .finally(() => {
        if (mounted) setLoading(false);
      });
  }, [slot]);

  // Ads are optional progressive enhancement. Reserving a spinner card for
  // them caused a visible layout shift on every screen even though most slots
  // have no active sponsors.
  if (loading) {
    return null;
  }

  if (ads.length === 0) {
    return null;
  }

  const itemWidth = Math.max(0, Math.min(width - 48 * effectiveScale, 320 * effectiveScale));
  const itemHeight = itemWidth * 0.5;

  return (
    <Card>
      <SectionTitle title={title} subtitle="Featured partners" />
      <ScrollView
        horizontal
        pagingEnabled
        showsHorizontalScrollIndicator={false}
        contentContainerStyle={{ gap: 12 * effectiveScale, paddingVertical: 4 * effectiveScale }}
      >
        {ads.map((ad) => (
          <Pressable
            key={ad.id}
            onPress={() => {
              if (ad.link_url) {
                openExternal(ad.link_url);
              }
            }}
            style={{
              width: itemWidth,
              height: itemHeight,
              borderRadius: 16 * effectiveScale,
              backgroundColor: colors.panel,
              overflow: 'hidden',
              borderWidth: 1,
              borderColor: colors.border,
            }}
          >
            <Image
              source={{ uri: ad.image_url }}
              style={{ width: itemWidth, height: itemHeight }}
              resizeMode="cover"
            />
          </Pressable>
        ))}
      </ScrollView>
    </Card>
  );
}
