import 'package:material_ui/material_ui.dart';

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
    required this.cardArt,
    required this.onCardArt,
  });

  final Color primary;
  final Color onPrimary;
  final Color primaryPressed;
  final Color background;
  final Color surface;
  final Color surfaceMuted;
  final Color textPrimary;
  final Color textSecondary;

  final Color border;

  final Color borderStrong;
  final Color success;
  final Color successBg;
  final Color warning;
  final Color warningBg;
  final Color error;
  final Color errorBg;
  final Color cardArt;
  final Color onCardArt;

  static const light = WmColors(
    primary: Color(0xFF3C5D47),
    onPrimary: Color(0xFFFFFFFF),
    primaryPressed: Color(0xFF283E30),
    background: Color(0xFFF0F5F2),
    surface: Color(0xFFFFFFFF),
    surfaceMuted: Color(0xFFE0EBE6),
    textPrimary: Color(0xFF0A100D),
    textSecondary: Color(0xFF3B5E4D),
    border: Color(0xFFC2D6CC),
    borderStrong: Color(0xFF669980),
    success: Color(0xFF14653A),
    successBg: Color(0xFFDDF0E3),
    warning: Color(0xFF7A4F00),
    warningBg: Color(0xFFFBEBC8),
    error: Color(0xFFB3261E),
    errorBg: Color(0xFFFBE0DE),
    cardArt: Color(0xFF141F1A),
    onCardArt: Color(0xFFEFF5F2),
  );

  static const dark = WmColors(
    primary: Color(0xFF83AF92),
    onPrimary: Color(0xFF0A100C),
    primaryPressed: Color(0xFFA2C3AD),
    background: Color(0xFF141716),
    surface: Color(0xFF1D2120),
    surfaceMuted: Color(0xFF2A2F2D),
    textPrimary: Color(0xFFF1F4F3),
    textSecondary: Color(0xFFB2BCB8),
    border: Color(0xFF2A2F2D),
    borderStrong: Color(0xFF6B7672),
    success: Color(0xFF7FD6A0),
    successBg: Color(0xFF16301F),
    warning: Color(0xFFF2C265),
    warningBg: Color(0xFF3A2B08),
    error: Color(0xFFF2A7A1),
    errorBg: Color(0xFF3B1512),
    cardArt: Color(0xFF3D5C4D),
    onCardArt: Color(0xFFEFF5F2),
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
