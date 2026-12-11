import 'package:flutter/painting.dart';

/// Poppins type scale. `package: 'wm_ui'` is needed because the font is bundled here.
abstract final class WmText {
  static const _family = 'Poppins';
  static const _pkg = 'wm_ui';

  static TextStyle _s(double size, double line, FontWeight w) => TextStyle(
        fontFamily: _family,
        package: _pkg,
        fontSize: size,
        height: line / size,
        fontWeight: w,
      );

  static final display = _s(32, 40, FontWeight.w600)
      .copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
  static final title = _s(22, 28, FontWeight.w600);
  static final heading = _s(17, 24, FontWeight.w500);
  static final body = _s(15, 22, FontWeight.w400);
  static final caption = _s(13, 18, FontWeight.w400);
  static final button = _s(15, 20, FontWeight.w600);
}
