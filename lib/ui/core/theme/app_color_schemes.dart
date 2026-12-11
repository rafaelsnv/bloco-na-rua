import "package:flutter/material.dart";
import "package:bloco_na_rua/ui/core/tokens/app_colors.dart";

/// Light mode ColorScheme — Gelatina (soft candy pastels).
/// Primary: Fuchsia #C026D3 | Secondary: Mint #0F766E | Tertiary: Amber #B45309
final ColorScheme lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: AppColors.primary,
  onPrimary: AppColors.textOnPrimary,
  primaryContainer: AppColors.primaryLight,
  // H4: inkFor(primaryLight) is white, which only reaches 2.7:1 on the light
  // container; the dedicated #A21CAF ink gives ~5.4:1 on #FAE8FF.
  onPrimaryContainer: AppColors.primaryContainerInkLight,
  secondary: AppColors.secondary,
  // Same derivation as dark: #0F766E carries white ink (≈5.5:1).
  onSecondary: AppColors.inkFor(AppColors.secondary),
  secondaryContainer: AppColors.secondaryContainerLight,
  onSecondaryContainer: AppColors.secondaryDark,
  tertiary: AppColors.tertiaryLight,
  // C1: the light amber fill is bright, so inkFor derives the near-black ink
  // (lum ≈ 0.68 > 0.4 threshold) instead of the old unreadable white.
  onTertiary: AppColors.inkFor(AppColors.tertiaryLight),
  tertiaryContainer: AppColors.tertiaryContainerLight,
  // ponytail: tertiaryDark (#78350F) on the very light amber wash #FEF3C7
  // gives ~10:1 contrast; the previous tertiary only hit ~4.7:1.
  onTertiaryContainer: AppColors.tertiaryDark,
  error: AppColors.error,
  onError: AppColors.textOnPrimary,
  errorContainer: AppColors.errorContainerLight,
  // H3: the near-white error wash needs dark ink (14.3:1); the red ink only
  // reached 3.95:1.
  onErrorContainer: AppColors.inkFor(AppColors.errorContainerLight),
  surface: AppColors.surfaceLight,
  surfaceContainerLowest: AppColors.backgroundLight,
  surfaceContainerLow: AppColors.surfaceVariantLight,
  surfaceContainer: AppColors.surfaceContainerLight,
  surfaceContainerHigh: AppColors.surfaceContainerHighLight,
  surfaceContainerHighest: AppColors.surfaceContainerHighestLight,
  onSurface: AppColors.textPrimary,
  onSurfaceVariant: AppColors.textSecondary,
  outline: AppColors.borderLight,
  outlineVariant: AppColors.surfaceVariantLight,
  shadow: AppColors.shadow,
  scrim: AppColors.scrim,
  inverseSurface: AppColors.textPrimary,
  onInverseSurface: AppColors.textOnPrimary,
  inversePrimary: AppColors.primaryLight,
);

/// Dark mode ColorScheme — Gelatina (soft candy pastels).
final ColorScheme darkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: AppColors.primaryLight,
  onPrimary: AppColors.textOnPrimaryDark,
  primaryContainer: AppColors.primaryDark,
  // H4: the deep fuchsia container carries white ink; the old light
  // container ink only reached 3.3:1.
  onPrimaryContainer: AppColors.inkFor(AppColors.primaryDark),
  // H1: mirror the light scheme — the shared mint fill derives white ink
  // via inkFor (≈5.5:1) instead of the deep teal ink that failed at 2.9:1.
  secondary: AppColors.secondary,
  onSecondary: AppColors.inkFor(AppColors.secondary),
  secondaryContainer: AppColors.secondaryContainerDark,
  // ponytail: light mint on the muted deep-teal container for WCAG AA contrast
  // (~12:1) instead of bright teal on dark teal (~3:1).
  onSecondaryContainer: AppColors.secondaryContainerInkDark,
  tertiary: AppColors.tertiary,
  onTertiary: AppColors.textOnPrimary,
  tertiaryContainer: AppColors.tertiaryContainerDark,
  // ponytail: #FDE68A on the deep #451A03 amber container gives very high
  // contrast (≈10:1); the light container ink misread on the dark ground.
  onTertiaryContainer: AppColors.tertiaryContainerInkDark,
  error: AppColors.errorDark,
  onError: AppColors.textOnPrimary,
  errorContainer: AppColors.errorContainerDark,
  onErrorContainer: AppColors.errorContainerLight,
  surface: AppColors.surfaceDark,
  onSurface: AppColors.textPrimaryDark,
  surfaceContainerLowest: AppColors.backgroundDark,
  surfaceContainerLow: AppColors.surfaceVariantDark,
  surfaceContainer: AppColors.surfaceContainerDark,
  surfaceContainerHigh: AppColors.surfaceContainerHighDark,
  surfaceContainerHighest: AppColors.surfaceContainerHighestDark,
  onSurfaceVariant: AppColors.textSecondaryDark,
  outline: AppColors.borderDark,
  outlineVariant: AppColors.surfaceVariantDark,
  shadow: AppColors.shadow,
  scrim: AppColors.scrim,
  inverseSurface: AppColors.textPrimaryDark,
  onInverseSurface: AppColors.textPrimary,
  inversePrimary: AppColors.primary,
);
