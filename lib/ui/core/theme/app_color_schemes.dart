import "package:flutter/material.dart";
import "package:bloco_na_rua/ui/core/tokens/app_colors.dart";

/// Light mode ColorScheme — Fireworks on Velvet.
/// Primary: Violet #7C3AED | Accent: Gold #B45309 | Secondary: Magenta #E11D74
final ColorScheme lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: AppColors.primary,
  onPrimary: AppColors.textOnPrimary,
  primaryContainer: AppColors.primaryLight,
  // H4: inkFor(primaryLight) is white, which only reaches 2.7:1 on the violet
  // container; the darker primary ink gives 6.4:1.
  onPrimaryContainer: AppColors.textPrimary,
  secondary: AppColors.secondary,
  // Same derivation as dark: #E11D74 carries white ink (4.5:1).
  onSecondary: AppColors.inkFor(AppColors.secondary),
  secondaryContainer: AppColors.secondaryContainerLight,
  onSecondaryContainer: AppColors.secondaryDark,
  tertiary: AppColors.tertiaryLight,
  // C1: the light mint fill is bright, so inkFor derives the near-black ink
  // (10.5:1) instead of the old unreadable white (1.66:1).
  onTertiary: AppColors.inkFor(AppColors.tertiaryLight),
  tertiaryContainer: AppColors.tertiaryContainerLight,
  // ponytail: tertiaryDark (#164E63) on the very light cyan wash gives ~8:1
  // contrast; the previous tertiary (#0E7490) only hit ~4.7:1.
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

/// Dark mode ColorScheme — Fireworks on Velvet.
final ColorScheme darkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: AppColors.primaryLight,
  onPrimary: AppColors.textOnPrimaryDark,
  primaryContainer: AppColors.primaryDark,
  // H4: the deep violet container carries white ink (9.0:1); the old light
  // violet ink only reached 3.3:1.
  onPrimaryContainer: AppColors.inkFor(AppColors.primaryDark),
  // H1: mirror the light scheme — the shared magenta fill derives white ink
  // via inkFor (4.5:1) instead of the maroon ink that failed at 2.9:1.
  secondary: AppColors.secondary,
  onSecondary: AppColors.inkFor(AppColors.secondary),
  secondaryContainer: AppColors.secondaryContainerDark,
  // ponytail: light pink on the muted maroon container for WCAG AA contrast
  // (~12:1) instead of bright magenta on dark wine (~3:1).
  onSecondaryContainer: AppColors.secondaryContainerInkDark,
  tertiary: AppColors.tertiary,
  onTertiary: AppColors.textOnPrimary,
  tertiaryContainer: AppColors.tertiaryContainerDark,
  onTertiaryContainer: AppColors.tertiaryContainerLight,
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
