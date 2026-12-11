// ignore_for_file: avoid_print
// Run from packages/wm_ui:  dart run tool/contrast.dart
// Checks every text/background pair against WCAG AA.
import 'dart:math';

double _lin(int v) {
  final s = v / 255;
  return s <= 0.03928 ? s / 12.92 : pow((s + 0.055) / 1.055, 2.4).toDouble();
}

double _lum(int c) =>
    0.2126 * _lin((c >> 16) & 0xFF) +
    0.7152 * _lin((c >> 8) & 0xFF) +
    0.0722 * _lin(c & 0xFF);

double ratio(int a, int b) {
  final la = _lum(a), lb = _lum(b);
  return (max(la, lb) + 0.05) / (min(la, lb) + 0.05);
}

void main() {
  final themes = <String, Map<String, int>>{
    'light': {
      'primary': 0x3C5D47, 'onPrimary': 0xFFFFFF, 'background': 0xF0F5F2,
      'surface': 0xFFFFFF, 'surfaceMuted': 0xE0EBE6, 'textPrimary': 0x0A100D,
      'textSecondary': 0x3B5E4D, 'borderStrong': 0x669980,
      'success': 0x14653A, 'successBg': 0xDDF0E3, 'warning': 0x7A4F00,
      'warningBg': 0xFBEBC8, 'error': 0xB3261E, 'errorBg': 0xFBE0DE,
    },
    'dark': {
      'primary': 0x83AF92, 'onPrimary': 0x0A100C, 'background': 0x0A0F0D,
      'surface': 0x141F1A, 'surfaceMuted': 0x293D33, 'textPrimary': 0xEFF5F2,
      'textSecondary': 0xA1C4B3, 'borderStrong': 0x527A66,
      'success': 0x7FD6A0, 'successBg': 0x16301F, 'warning': 0xF2C265,
      'warningBg': 0x3A2B08, 'error': 0xF2A7A1, 'errorBg': 0x3B1512,
    },
  };
  // (foreground, background, minimum ratio)
  const pairs = [
    ['onPrimary', 'primary', 4.5],
    ['textPrimary', 'background', 4.5],
    ['textPrimary', 'surface', 4.5],
    ['textSecondary', 'background', 4.5],
    ['textSecondary', 'surface', 4.5],
    ['textSecondary', 'surfaceMuted', 4.5],
    ['success', 'successBg', 4.5],
    ['warning', 'warningBg', 4.5],
    ['error', 'errorBg', 4.5],
    ['error', 'surface', 4.5],
    ['primary', 'surface', 4.5],
    ['borderStrong', 'surface', 3.0],
  ];
  var failed = false;
  themes.forEach((name, t) {
    print('== $name');
    for (final p in pairs) {
      final r = ratio(t[p[0]]!, t[p[1]]!);
      final ok = r >= (p[2] as double);
      if (!ok) failed = true;
      print('${ok ? "PASS" : "FAIL"}  ${r.toStringAsFixed(2)}  '
          '${p[0]} on ${p[1]} (min ${p[2]})');
    }
  });
  if (failed) throw Exception('Contrast check failed');
}
