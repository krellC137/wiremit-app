import 'package:flutter/widgets.dart';

/// 4 pt grid.
abstract final class WmSpace {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double screen = 20;
}

abstract final class WmRadius {
  static const double input = 8;
  static const double card = 12;
  static const double pill = 999;
}

abstract final class WmSize {
  static const double touchTarget = 48;
  static const double button = 52;
  static const double icon = 24;
  static const double iconStroke = 1.5;
}

abstract final class WmMotion {
  static const Duration duration = Duration(milliseconds: 200);
  static const Curve curve = Curves.easeOut;

  /// Zero duration when the system "reduce motion" setting is on.
  static Duration of(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
}
