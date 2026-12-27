import { ActivityIndicator, Image, Pressable, StyleSheet, Text, View } from 'react-native';
import { LinearGradient } from 'expo-linear-gradient';
import { useThemeColors } from '@/lib/useThemeColors';

export function LoadingScreen({
  message = 'Loading your guide…',
  ready = false,
  onContinue,
}: {
  message?: string;
  ready?: boolean;
  onContinue?: () => void;
}) {
  const colors = useThemeColors();

  return (
    <Pressable
      style={styles.root}
      onPress={ready ? onContinue : undefined}
      disabled={!ready}
      accessibilityRole="button"
      accessibilityLabel={ready ? 'Tap anywhere to open the app' : 'Loading'}
    >
      <LinearGradient colors={[colors.bg, colors.panel]} style={styles.backdrop}>
        <View style={[styles.logoPanel, { backgroundColor: colors.panel, borderColor: colors.border }]}>
          <Image source={require('@/assets/images/logo.png')} style={styles.logo} resizeMode="contain" />
        </View>
        <Text style={[styles.title, { color: colors.ink }]}>Light Rail Deals</Text>
        <Text style={[styles.subtitle, { color: colors.muted }]}>{ready ? 'Tap anywhere to continue' : message}</Text>
        {ready ? null : <ActivityIndicator color={colors.brand} style={styles.spinner} />}
      </LinearGradient>
    </Pressable>
  );
}

const styles = StyleSheet.create({
  root: {
    flex: 1,
  },
  backdrop: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    padding: 24,
  },
  logoPanel: {
    width: 104,
    height: 104,
    borderRadius: 26,
    borderWidth: 1,
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: 18,
  },
  logo: {
    width: 72,
    height: 72,
  },
  title: {
    fontSize: 28,
    fontWeight: '800',
    letterSpacing: 0.2,
  },
  subtitle: {
    marginTop: 8,
    fontSize: 14,
    fontWeight: '600',
  },
  spinner: {
    marginTop: 28,
  },
});
