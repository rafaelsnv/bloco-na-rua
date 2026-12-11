// Design system color tokens for Bloco na Rua — Gelatina theme
// (soft candy pastels: fuchsia + mint + amber over soft rose/plum surfaces).
// Single source of truth for all color constants.

import "package:flutter/material.dart";

class AppColors {
  AppColors._();

  // Group 1 — Primary (Fuchsia)
  static const Color primary = Color(0xFFC026D3);
  static const Color primaryLight = Color(0xFFF0ABFC);
  static const Color primaryDark = Color(0xFF86198F);

  /// Very light fuchsia container for light mode. [inkFor] on this fill
  /// already resolves to dark ink, but [primaryContainerInkLight] pins the
  /// deep #A21CAF brand ink (~5.4:1 on #FAE8FF) instead of near-black.
  static const Color primaryContainerLight = Color(0xFFFAE8FF);

  /// Deep fuchsia ink (on-container) color for [primaryContainerLight] — #A21CAF.
  static const Color primaryContainerInkLight = Color(0xFFA21CAF);

  // Group 2 — Secondary (Mint)
  static const Color secondary = Color(0xFF0F766E);
  static const Color secondaryLight = Color(0xFF2DD4BF);
  static const Color secondaryDark = Color(0xFF115E59);
  // ponytail: very light mint wash for container surface in light mode;
  // deep teal text on this hits WCAG AA (~8.9:1) instead of the saturated
  // secondaryLight (~2.9:1) the previous default would have.
  static const Color secondaryContainerLight = Color(0xFFCCFBF1);
  // ponytail: the dark container is a muted deep teal (~15% of the hue over the
  // dark surface), NOT the saturated secondaryDark — the saturated base made
  // the invite-code card the loudest block on screen in dark mode.
  static const Color secondaryContainerDark = Color(0xFF134E4A);

  /// Ink (on-container) color for [secondaryContainerDark] — #99F6E4.
  static const Color secondaryContainerInkDark = Color(0xFF99F6E4);

  // Group 3 — Accent / CTA (Cherry)
  // H9: white ink on this rose-600 fill clears WCAG AA (~4.7:1);
  // the near-white ink (#FBF5F9) hits #FBF5F9 on #E11D48 ≈ 4.39:1.
  static const Color accent = Color(0xFFE11D48);
  static const Color accentLight = Color(0xFFE11D48);
  static const Color accentDark = Color(0xFF881337);

  // Group 4 — Tertiary (Amber)
  static const Color tertiary = Color(0xFFB45309);
  static const Color tertiaryLight = Color(0xFFFCD34D);
  static const Color tertiaryDark = Color(0xFF78350F);
  static const Color tertiaryContainerLight = Color(0xFFFEF3C7);

  /// Muted amber container for dark mode — see [secondaryContainerDark].
  static const Color tertiaryContainerDark = Color(0xFF451A03);

  /// Ink (on-container) color for [tertiaryContainerDark] — #FDE68A.
  static const Color tertiaryContainerInkDark = Color(0xFFFDE68A);

  // Group 5 — Semantic
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFDC2626);
  static const Color errorDark = Color(0xFFF87171);
  static const Color errorContainerLight = Color(0xFFFEE2E2);
  static const Color errorContainerDark = Color(0xFF991B1B);
  static const Color info = Color(0xFF0EA5E9);

  /// Heading ink for the "info" role on light surfaces — a deeper cyan than
  /// [info] so it passes AA against the near-white light background.
  static const Color infoHeadingLight = Color(0xFF0369A1);

  /// Heading ink for the "info" role on dark surfaces — a lighter cyan that
  /// passes AA against the dark background.
  static const Color infoHeadingDark = Color(0xFF38BDF8);
  static const Color warningContainerLight = Color(0xFF78350F);
  static const Color warningContainerDark = Color(0xFF451A03);
  static const Color infoContainerLight = Color(0xFF0C4A6E);
  static const Color infoContainerDark = Color(0xFF075985);
  static const Color successContainerLight = Color(0xFF14532D);
  static const Color successContainerDark = Color(0xFF052E16);

  /// Severity inks for the neutral snackbar surface (H6).
  ///
  /// The snackbar surface is `colorScheme.inverseSurface`, which flips
  /// lightness with the theme — near-black #1C1917 in light mode and
  /// near-white #FAFAF9 in dark mode. A single severity hue therefore has to
  /// clear 3:1 against BOTH, which only works in a mid-luminance band
  /// (0.13 – 0.29). [success] (#16A34A) and [error] (#DC2626) already sit
  /// there; amber (#F59E0B, 2.06:1 on white) and cyan (#0EA5E9, 2.66:1 on
  /// white) did not, so they get dedicated inks.
  static const Color warningInk = Color(0xFFB45309);
  static const Color infoInk = Color(0xFF0284C7);

  /// Shadow base color for the color scheme — opaque black; the elevation
  /// tokens apply the alpha on top of it.
  static const Color shadow = Color(0xFF000000);

  /// Scrim color for modal barriers — opaque black.
  static const Color scrim = Color(0xFF000000);

  // Group 6 — Surface Light (soft rose tonal ladder)
  static const Color backgroundLight = Color(0xFFFCF4F8);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceVariantLight = Color(0xFFF9EAF1);
  static const Color surfaceContainerLight = Color(0xFFF9EBF2);
  static const Color surfaceContainerHighLight = Color(0xFFF4DCE7);
  static const Color surfaceContainerHighestLight = Color(0xFFECCFDD);
  static const Color surfaceNeutralLight = Color(0xFFF5EEF2);
  // H8: 4.23:1 non-text contrast on white.
  static const Color borderLight = Color(0xFFC2558A);

  // Group 7 — Surface Dark (deep plum)
  // WCAG relative-luminance checks (Revision L): surface/background
  // #342844 vs #171020 = 1.36:1, keeping a dark theme with clearly visible
  // card separation. The container ladder climbs from surfaceDark with
  // similar perceptual steps (same plum hue family, luminance ascending) and
  // stays below #524063 so no lavender-mid-tone surfaces appear.
  static const Color backgroundDark = Color(0xFF171020);
  static const Color surfaceDark = Color(0xFF342844);
  static const Color surfaceVariantDark = Color(0xFF3C2E4A);
  static const Color surfaceContainerDark = Color(0xFF433452);
  static const Color surfaceContainerHighDark = Color(0xFF4A3959);
  static const Color surfaceContainerHighestDark = Color(0xFF524063);
  // H8: 6.47:1 non-text contrast on the dark surface #342844.
  static const Color borderDark = Color(0xFFC9A9C0);

  // Group 8 — Text Light
  // #231620 on the soft rose #FCF4F8 background ≈ 15:1.
  static const Color textPrimary = Color(0xFF231620);
  static const Color textSecondary = Color(0xFF5C4A55);
  static const Color textTertiary = Color(0xFF7A6570);
  static const Color textDisabled = Color(0xFFAC9AA4);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Group 9 — Text Dark
  // On surfaceDark #342844 (Revision L): primary = 12.74:1, secondary = 8.72:1,
  // tertiary = 4.63:1, disabled = 2.80:1 (intentionally muted). The darker
  // surface improves every ink ratio while preserving the requested dark plum
  // separation from #171020; every requested text floor remains satisfied.
  static const Color textPrimaryDark = Color(0xFFFBF5F9);
  static const Color textSecondaryDark = Color(0xFFDCC9D6);
  static const Color textTertiaryDark = Color(0xFFA88FA0);
  static const Color textDisabledDark = Color(0xFF806B79);
  // Ink on the dark-mode primary fill #F0ABFC ≈ 5.7:1.
  static const Color textOnPrimaryDark = Color(0xFF701A75);

  /// Luminance above which a fill gets dark ink instead of light ink.
  /// Single source of truth for the "readable foreground on a fill" rule.
  static const double inkLuminanceThreshold = 0.4;

  /// Readable foreground for [fill]: near-black on light fills, near-white on
  /// dark fills. Brightness-independent on purpose — a light fill always wants
  /// dark ink, even in dark mode.
  static Color inkFor(Color fill) =>
      fill.computeLuminance() > inkLuminanceThreshold
      ? textPrimary
      : textOnPrimary;

  /// Low-alpha wash of [c], used for tinted/soft backgrounds.
  static Color tint(Color c, [double alpha = 0.10]) =>
      c.withValues(alpha: alpha);
}
