import 'package:material_ui/material_ui.dart';
import '../tokens/colors.dart';
import '../tokens/layout.dart';
import '../tokens/typography.dart';

enum WmWalletPlatform { apple, google }

class WmWalletButton extends StatefulWidget {
  const WmWalletButton({
    super.key,
    required this.onPressed,
    this.platform,
  });

  final VoidCallback? onPressed;
  final WmWalletPlatform? platform;

  @override
  State<WmWalletButton> createState() => _WmWalletButtonState();
}

class _WmWalletButtonState extends State<WmWalletButton> {
  bool _pressed = false;

  WmWalletPlatform _platform(BuildContext context) =>
      widget.platform ??
      (Theme.of(context).platform == TargetPlatform.iOS
          ? WmWalletPlatform.apple
          : WmWalletPlatform.google);

  bool get _enabled => widget.onPressed != null;

  void _setPressed(bool v) {
    if (_enabled) setState(() => _pressed = v);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.wm;
    final apple = _platform(context) == WmWalletPlatform.apple;
    final dark = Theme.of(context).brightness == Brightness.dark;

    final invert = apple && dark;
    final fill = invert ? const Color(0xFFFFFFFF) : const Color(0xFF000000);
    final ink = invert ? const Color(0xFF000000) : const Color(0xFFFFFFFF);
    final label = apple ? 'Add to Apple Wallet' : 'Add to Google Wallet';
    final radius = apple ? WmRadius.input : WmRadius.pill;

    return Semantics(
      button: true,
      enabled: _enabled,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onPressed,
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        child: AnimatedOpacity(
          duration: WmMotion.of(context),
          opacity: !_enabled ? 0.4 : (_pressed ? 0.8 : 1),
          child: Container(
            constraints: const BoxConstraints(minHeight: WmSize.button),
            padding: const EdgeInsets.symmetric(
              horizontal: WmSpace.lg,
              vertical: WmSpace.sm,
            ),
            decoration: BoxDecoration(
              color: fill,
              borderRadius: BorderRadius.circular(radius),
              border: Border.all(
                color: apple && !dark ? fill : c.borderStrong,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomPaint(
                  size: const Size(WmSize.icon, WmSize.icon),
                  painter: _WalletGlyph(body: ink, cutout: fill),
                ),
                const SizedBox(width: WmSpace.sm),
                Flexible(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: WmText.button.copyWith(color: ink),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WalletGlyph extends CustomPainter {
  _WalletGlyph({required this.body, required this.cutout});

  final Color body;
  final Color cutout;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final back = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, h * 0.2, w, h * 0.72),
      Radius.circular(w * 0.16),
    );
    canvas.drawRRect(back, Paint()..color = body);

    final flap = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.12, h * 0.08, w * 0.7, h * 0.3),
      Radius.circular(w * 0.1),
    );
    canvas.drawRRect(flap, Paint()..color = body);
    canvas.drawRRect(
      flap.deflate(1.5),
      Paint()
        ..color = cutout
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    canvas.drawCircle(
      Offset(w * 0.78, h * 0.58),
      w * 0.09,
      Paint()..color = cutout,
    );
  }

  @override
  bool shouldRepaint(_WalletGlyph old) =>
      old.body != body || old.cutout != cutout;
}
