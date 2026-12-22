import { createContext, useContext, useMemo, type ReactNode } from 'react';
import { darkTheme, nbaDarkTheme, nbaTheme, theme, type ThemeColors } from './theme';
import { useAppColorScheme } from './colorScheme';
import { useAppTheme } from './appTheme';

// Lets a subtree pin its own palette regardless of the global theme — the
// All-Star 2027 tab uses this to always render the NBA palette.
const ThemeColorsOverrideContext = createContext<ThemeColors | null>(null);

export function ThemeColorsOverride({ colors, children }: { colors: ThemeColors; children: ReactNode }) {
  return <ThemeColorsOverrideContext.Provider value={colors}>{children}</ThemeColorsOverrideContext.Provider>;
}

export function useThemeColors(): ThemeColors {
  const override = useContext(ThemeColorsOverrideContext);
  const { scheme, highContrast } = useAppColorScheme();
  const { nbaAllStarEnabled } = useAppTheme();

  return useMemo(() => {
    if (override) return override;
    const base = nbaAllStarEnabled ? (scheme === 'dark' ? nbaDarkTheme : nbaTheme) : scheme === 'dark' ? darkTheme : theme;
    if (!highContrast) return base;

    return {
      ...base,
      bg: scheme === 'dark' ? '#000000' : '#ffffff',
      panel: scheme === 'dark' ? '#000000' : '#ffffff',
      ink: scheme === 'dark' ? '#ffffff' : '#000000',
      ink2: scheme === 'dark' ? '#ffffff' : '#000000',
      border: scheme === 'dark' ? '#ffffff' : '#000000',
      muted: scheme === 'dark' ? '#ffffff' : '#000000',
      subtle: scheme === 'dark' ? '#ffffff' : '#000000',
      accent: scheme === 'dark' ? '#ffffff' : '#000000',
    };
  }, [override, highContrast, scheme, nbaAllStarEnabled]);
}
