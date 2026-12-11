<!-- Context: project-intelligence/lookup/design-tokens | Priority: high | Version: 1.2 | Updated: 2026-12-04 -->

# Design Tokens Lookup - "Gelatina"

**Core Concept**: Design system "Gelatina" (soft candy pastels, pt-BR UI). Fuchsia #C026D3 primary, Mint secondary, Cherry CTA accent, Amber tertiary. Each token type has exactly ONE source of truth file — never introduce a second scale or inline literal.

---

## Token Map

| Token | Location | Notes |
|-------|----------|-------|
| `AppColors` | `lib/ui/core/tokens/app_colors.dart` | ONLY place with `Color(0x` literals |
| `AppColors.inkFor(fill)` | `app_colors.dart` | Unique luminance rule, threshold `0.4` (`inkLuminanceThreshold`) |
| `AppElevation` | `lib/ui/core/tokens/app_elevation.dart` | Scale: none/sm/md/lg/xl/xxl |
| `Spacing` + `AppIconSizes` | `lib/ui/core/tokens/app_spacing.dart` | BOTH live in one file; sizes 14/16/20/24/28/32/40/44/48 |
| `Radii` | `lib/ui/core/tokens/app_radius.dart` | button/input 12 (`radiusMd`), card 16 (`radiusLg`), chip pill, bottomSheet 24; `outlineWidth` = 1.5 |
| Typography | `lib/ui/core/tokens/app_typography.dart` | Bricolage Grotesque (display/headlines) + DM Sans (body/labels); `google_fonts` `allowRuntimeFetching=false`; bundled TTFs w500/600/700 in `assets/fonts/`. Sora retained in assets + pubspec only for logo assets |
| `AppTextColors` | `lib/ui/core/theme/app_text_colors.dart` | Extension |

> ⚠️ There is NO `app_icon_sizes.dart` file — `AppIconSizes` lives inside `app_spacing.dart`.

---

## Palette (verified, Revisions A–L)

| Role | Light | Dark |
|------|-------|------|
| Primary | Fuchsia `#C026D3` | `#F0ABFC` (`primaryContainerInkLight` `#A21CAF`) |
| Secondary | Mint `#0F766E` | `#2DD4BF` |
| Accent CTA | Cherry `#E11D48` (both modes) | darkened `accentDark` `#881337` |
| Accent ink | `AppColors.textOnPrimary` — pure white `#FFFFFF` on `#E11D48` ≈ 4.70:1 (AA) | same |
| Tertiary fill | Amber `#FCD34D` | `#B45309` |
| Warning ink | `#B45309` (unchanged; snackbar amber) | same |
| Background | `#FCF4F8` soft rose | `#171020` |
| Surface | `#FFFFFF` | `#342844` (≈1.36:1 vs bg) |
| Surface ladder (dark) | — | `surfaceVariantDark #3C2E4A`, `surfaceContainerDark #433452`, `surfaceContainerHighDark #4A3959`, `surfaceContainerHighestDark #524063` |
| Border | `#C2558A` (≈4.2:1 non-text on white) | `#C9A9C0` (≈6.5:1 vs surface) |
| Text primary | — | `#FBF5F9` (≈12.7:1) |
| Text secondary | — | `#DCC9D6` (≈8.7:1) |
| Text tertiary | — | `#A88FA0` (≈4.6:1) |
| Text disabled | — | `#806B79` |

> ⚠️ Accent ink invariant changed: the old near-white-ink invariant (`#FBF5F9`/`#FAFAF9` ≈4.37:1) FAILED AA and was replaced. Accent ink is now `AppColors.textOnPrimary` (pure white) — it is NOT `textPrimaryDark` anymore.

---

## Status Chip Mapping

- Meeting status uses `cs.secondaryContainer` (done) or `AppColors.warning` (soon/upcoming).
- Accent is NEVER used for status.

---

## Invariants (do NOT undo)

- `AppElevation` is the only elevation scale (no `AppCardElevation`, no inline `Colors.white` shadows)
- `AppColors.inkFor` (threshold 0.4) is the only luminance rule; `computeLuminance` only in `app_colors.dart`
- Accent variant ink = `AppColors.textOnPrimary` (pure white `#FFFFFF` on `#E11D48` ≈ 4.70:1, AA)
- Disabled filled-button ink derived from its fill via `inkFor` (fixed a real 2.0:1 failure)
- `Radii.outlineWidth = 1.5`
- `AppIconTile` is the only icon-tile widget
- `AppStateView` backs `AppEmpty`/`AppError`; `AppSpinner` backs all spinners
- `Color(0x` literals only in `app_colors.dart`
- No relative imports (`import '..`) anywhere in `lib/ui/`
- No raw `AlertDialog(`/`showDialog(`/`SnackBar(` outside core widgets
- `ContentWidthLimiter` caps content at `Spacing.maxContentWidth` (720)
- Snackbar surface is `colorScheme.inverseSurface`; severity carried by the icon (fab clearance `Spacing.snackbarFabClearance` = 88)

---

## Reference

- Current open items: `../living-notes.md`
- Architecture context: `../concepts/architecture.md`
