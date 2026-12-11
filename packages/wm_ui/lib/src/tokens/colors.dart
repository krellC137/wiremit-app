import 'package:material_ui/material_ui.dart';

/// Semantic colour tokens. Screens and components read these, never raw hex.
@immutable
class WmColors extends ThemeExtension<WmColors> {
  const WmColors({
    required this.primary,
    required this.onPrimary,
    required this.primaryPressed,
    required this.background,
    required this.surface,
    required this.surfaceMuted,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.borderStrong,
    required this.success,
    required this.successBg,
    required this.warning,
    required this.warningBg,
    required this.error,
    required this.errorBg,
  });

  final Color primary;
  final Color onPrimary;
  final Color primaryPressed;
  final Color background;
  final Color surface;
  final Color surfaceMuted;
  final Color textPrimary;
  final Color textSecondary;

  /// Dividers and card edges (decorative).
  final Color border;

  /// Input borders and outlined buttons (needs 3:1 against the surface).
  final Color borderStrong;
  final Color success;
  final Color successBg;
  final Color warning;
  final Color warningBg;
  final Color error;
  final Color errorBg;

  static const light = WmColors(
    primary: Color(0xFF3C5D47), // primary-700
    onPrimary: Color(0xFFFFFFFF),
    primaryPressed: Color(0xFF283E30), // primary-800
    background: Color(0xFFF0F5F2), // background-50
    surface: Color(0xFFFFFFFF),
    surfaceMuted: Color(0xFFE0EBE6), // background-100
    textPrimary: Color(0xFF0A100D), // text-950
    textSecondary: Color(0xFF3B5E4D), // text-700
    border: Color(0xFFC2D6CC), // background-200
    borderStrong: Color(0xFF669980), // background-500
    success: Color(0xFF14653A),
    successBg: Color(0xFFDDF0E3),
    warning: Color(0xFF7A4F00),
    warningBg: Color(0xFFFBEBC8),
    error: Color(0xFFB3261E),
    errorBg: Color(0xFFFBE0DE),
  );

  static const dark = WmColors(
    primary: Color(0xFF83AF92), // primary-600 (dark scale)
    onPrimary: Color(0xFF0A100C), // primary-50 (dark scale)
    primaryPressed: Color(0xFFA2C3AD),
    background: Color(0xFF0A0F0D),
    surface: Color(0xFF141F1A),
    surfaceMuted: Color(0xFF293D33),
    textPrimary: Color(0xFFEFF5F2),
    textSecondary: Color(0xFFA1C4B3),
    border: Color(0xFF293D33),
    borderStrong: Color(0xFF527A66),
    success: Color(0xFF7FD6A0),
    successBg: Color(0xFF16301F),
    warning: Color(0xFFF2C265),
    warningBg: Color(0xFF3A2B08),
    error: Color(0xFFF2A7A1),
    errorBg: Color(0xFF3B1512),
  );

  @override
  WmColors copyWith() => this;

  @override
  WmColors lerp(ThemeExtension<WmColors>? other, double t) =>
      other is WmColors && t >= 0.5 ? other : this;
}

extension WmColorsContext on BuildContext {
  WmColors get wm => Theme.of(this).extension<WmColors>()!;
}
