import { useMemo, useRef, useState } from 'react';
import { Modal, Platform, Pressable, ScrollView, Text, View, useWindowDimensions } from 'react-native';
import { BlurView } from 'expo-blur';
import { LiquidGlassView, isLiquidGlassSupported } from '@callstack/liquid-glass';
import { useThemeColors } from '@/lib/useThemeColors';
import { useAppColorScheme } from '@/lib/colorScheme';
import { useDynamicType } from '@/lib/dynamicType';

export type SimpleListPickerEntry = { value: string; label: string; count: number };

/**
 * Anchored dropdown for single-value filters. The trigger stays compact
 * ("LABEL: Value ▾") and the option panel floats directly beneath it instead
 * of opening as a centered modal, so filter controls feel like dropdowns.
 */
export function SimpleListPicker({
  entries,
  selected,
  onSelect,
  label,
  itemNoun = 'item',
  allLabel = 'All',
  allCount,
  showAll = true,
}: {
  entries: SimpleListPickerEntry[];
  selected: string;
  onSelect: (value: string) => void;
  label: string;
  itemNoun?: string;
  allLabel?: string;
  /** Override for the count shown beside the "All" row (default: sum of entry counts). */
  allCount?: number;
  showAll?: boolean;
}) {
  const colors = useThemeColors();
  const { effectiveScale } = useDynamicType();
  const { scheme } = useAppColorScheme();
  const { height: windowHeight } = useWindowDimensions();
  const triggerRef = useRef<View>(null);
  const [open, setOpen] = useState(false);
  const [anchor, setAnchor] = useState({ x: 0, y: 0, width: 0, height: 0 });

  const total = useMemo(
    () => allCount ?? entries.reduce((sum, entry) => sum + entry.count, 0),
    [entries, allCount],
  );
  const selectedEntry = useMemo(() => entries.find((e) => e.value === selected), [entries, selected]);
  const hasSelection = Boolean(selectedEntry);
  const dark = scheme === 'dark';

  function openDropdown() {
    triggerRef.current?.measureInWindow((x, y, width, height) => {
      setAnchor({ x, y, width, height });
      setOpen(true);
    });
  }

  function select(value: string) {
    setOpen(false);
    onSelect(value);
  }

  const panelWidth = Math.max(anchor.width, 240);
  const spaceBelow = windowHeight - (anchor.y + anchor.height) - 24;
  const openAbove = spaceBelow < 220 && anchor.y > spaceBelow;
  const panelMaxHeight = Math.min(320, openAbove ? anchor.y - 24 : spaceBelow);
  const panelTop = openAbove ? Math.max(anchor.y - panelMaxHeight - 6, 12) : anchor.y + anchor.height + 6;

  const listContent = (
    <ScrollView bounces={false} style={{ flexGrow: 0 }} contentContainerStyle={{ paddingVertical: 4 }}>
      {showAll ? (
        <Pressable
          onPress={() => select('')}
          accessibilityRole="button"
          accessibilityLabel={allLabel}
          accessibilityState={{ selected: !hasSelection }}
          style={({ pressed }) => ({
            flexDirection: 'row',
            alignItems: 'center',
            justifyContent: 'space-between',
            gap: 12,
            paddingHorizontal: 16,
            paddingVertical: 12,
            backgroundColor: pressed ? colors.brand + '12' : 'transparent',
          })}
        >
          <Text
            style={{ color: !hasSelection ? colors.brand : colors.ink, fontSize: 15 * effectiveScale, flex: 1, fontWeight: !hasSelection ? '700' : '500' }}
            allowFontScaling={false}
          >
            {allLabel}
          </Text>
          <Text style={{ color: colors.muted, fontSize: 13 * effectiveScale }} allowFontScaling={false}>
            {total}
          </Text>
        </Pressable>
      ) : null}
      {entries.map((entry) => {
        const active = selected === entry.value;
        return (
          <Pressable
            key={entry.value}
            onPress={() => select(entry.value)}
            accessibilityRole="button"
            accessibilityLabel={`${entry.label}, ${entry.count} ${itemNoun}${entry.count === 1 ? '' : 's'}`}
            accessibilityState={{ selected: active }}
            style={({ pressed }) => ({
              flexDirection: 'row',
              alignItems: 'center',
              justifyContent: 'space-between',
              gap: 12,
              paddingHorizontal: 16,
              paddingVertical: 12,
              backgroundColor: pressed ? colors.brand + '12' : 'transparent',
            })}
          >
            <Text
              style={{ color: active ? colors.brand : colors.ink, fontSize: 15 * effectiveScale, flex: 1, fontWeight: active ? '700' : '500' }}
              allowFontScaling={false}
            >
              {entry.label}
            </Text>
            <Text style={{ color: colors.muted, fontSize: 13 * effectiveScale }} allowFontScaling={false}>
              {entry.count}
            </Text>
          </Pressable>
        );
      })}
    </ScrollView>
  );

  return (
    <View>
      <View ref={triggerRef} collapsable={false}>
        <Pressable
          onPress={openDropdown}
          accessibilityRole="button"
          accessibilityLabel={`${label}: ${selectedEntry?.label ?? allLabel}`}
          disabled={entries.length === 0}
          style={{
            flexDirection: 'row',
            alignItems: 'center',
            justifyContent: 'space-between',
            gap: 8,
            borderWidth: 1,
            borderColor: hasSelection ? colors.brand : colors.border,
            borderRadius: 14,
            paddingHorizontal: 14,
            paddingVertical: 10,
            backgroundColor: hasSelection ? colors.brandSoft : colors.panel,
            opacity: entries.length === 0 ? 0.5 : 1,
          }}
        >
          <Text style={{ color: colors.muted, fontSize: 11 * effectiveScale, fontWeight: '700', letterSpacing: 0.6 }} allowFontScaling={false}>
            {label.toUpperCase()}
          </Text>
          <View style={{ flexDirection: 'row', alignItems: 'center', gap: 6, flexShrink: 1 }}>
            <Text
              numberOfLines={1}
              style={{ color: hasSelection ? colors.brand : colors.ink, fontSize: 14 * effectiveScale, fontWeight: '600' }}
              allowFontScaling={false}
            >
              {selectedEntry?.label ?? allLabel}
            </Text>
            <Text style={{ color: colors.muted, fontSize: 12 * effectiveScale }} allowFontScaling={false}>
              {open ? '▴' : '▾'}
            </Text>
          </View>
        </Pressable>
      </View>

      <Modal visible={open} transparent animationType="fade" onRequestClose={() => setOpen(false)}>
        <View style={{ flex: 1 }}>
          <Pressable
            onPress={() => setOpen(false)}
            accessibilityLabel={`Close ${label.toLowerCase()} list`}
            style={{ position: 'absolute', top: 0, right: 0, bottom: 0, left: 0 }}
          />
          <View
            style={{
              position: 'absolute',
              top: panelTop,
              left: anchor.x,
              width: panelWidth,
              maxHeight: panelMaxHeight,
              borderRadius: 16,
              overflow: 'hidden',
              borderWidth: 1,
              borderColor: dark ? 'rgba(255,255,255,0.22)' : colors.border,
              // Android gets no real blur, so the fallback needs near-opaque
              // alpha to stay readable over page content.
              backgroundColor: Platform.OS === 'android' || !isLiquidGlassSupported
                ? dark
                  ? 'rgba(28,25,23,0.97)'
                  : 'rgba(255,255,255,0.97)'
                : 'transparent',
              ...colors.shadow,
            }}
          >
            {isLiquidGlassSupported ? (
              <LiquidGlassView effect="regular" colorScheme={scheme} style={{ position: 'absolute', top: 0, right: 0, bottom: 0, left: 0 }} />
            ) : Platform.OS === 'ios' ? (
              <BlurView intensity={90} tint={scheme} style={{ position: 'absolute', top: 0, right: 0, bottom: 0, left: 0 }} />
            ) : null}
            {listContent}
          </View>
        </View>
      </Modal>
    </View>
  );
}
