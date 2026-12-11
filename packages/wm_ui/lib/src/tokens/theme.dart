import 'package:material_ui/material_ui.dart';
import 'colors.dart';
import 'typography.dart';

abstract final class WmTheme {
  static ThemeData light() => _build(WmColors.light, Brightness.light);
  static ThemeData dark() => _build(WmColors.dark, Brightness.dark);

  static ThemeData _build(WmColors c, Brightness b) {
    return ThemeData(
      useMaterial3: true,
      brightness: b,
      fontFamily: 'Poppins',
      package: 'wm_ui',
      scaffoldBackgroundColor: c.background,
      colorScheme: ColorScheme(
        brightness: b,
        primary: c.primary,
        onPrimary: c.onPrimary,
        secondary: c.primary,
        onSecondary: c.onPrimary,
        error: c.error,
        onError: c.onPrimary,
        surface: c.surface,
        onSurface: c.textPrimary,
      ),
      textTheme: TextTheme(
        displayMedium: WmText.display,
        titleLarge: WmText.title,
        titleMedium: WmText.heading,
        bodyMedium: WmText.body,
        bodySmall: WmText.caption,
        labelLarge: WmText.button,
      ).apply(bodyColor: c.textPrimary, displayColor: c.textPrimary),
      dividerColor: c.border,
      splashFactory: NoSplash.splashFactory,
      extensions: [c],
    );
  }
}
