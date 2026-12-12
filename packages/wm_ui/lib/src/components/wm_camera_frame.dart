import 'package:material_ui/material_ui.dart';
import '../tokens/colors.dart';
import '../tokens/layout.dart';
import '../tokens/typography.dart';

enum WmFrameShape { document, face }

class WmCameraFrame extends StatelessWidget {
  const WmCameraFrame({
    super.key,
    required this.child,
    required this.hint,
    this.shape = WmFrameShape.document,
  });

  final Widget child;
  final String hint;
  final WmFrameShape shape;

  @override
  Widget build(BuildContext context) {
    final c = context.wm;
    final document = shape == WmFrameShape.document;

    return Semantics(
      label: hint,
      child: AspectRatio(
        aspectRatio: document ? 4 / 3 : 3 / 4,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(WmRadius.card),
          child: Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(color: c.cardArt, child: child),
              CustomPaint(
                painter: _GuidePainter(color: c.onCardArt, shape: shape),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: ColoredBox(
                  color: const Color(0x99000000),
                  child: Padding(
                    padding: const EdgeInsets.all(WmSpace.md),
                    child: Text(
                      hint,
                      textAlign: TextAlign.center,
                      style: WmText.caption.copyWith(color: c.onCardArt),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GuidePainter extends CustomPainter {
  _GuidePainter({required this.color, required this.shape});

  final Color color;
  final WmFrameShape shape;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    if (shape == WmFrameShape.face) {
      final oval = Rect.fromCenter(
        center: Offset(size.width / 2, size.height * 0.42),
        width: size.width * 0.62,
        height: size.height * 0.62,
      );
      canvas.drawOval(oval, paint);
      return;
    }

    final r = Rect.fromLTRB(
      WmSpace.xl,
      WmSpace.xl,
      size.width - WmSpace.xl,
      size.height - WmSpace.xxl * 2,
    );
    const len = 28.0;
    for (final corner in [
      [r.topLeft, 1.0, 1.0],
      [r.topRight, -1.0, 1.0],
      [r.bottomLeft, 1.0, -1.0],
      [r.bottomRight, -1.0, -1.0],
    ]) {
      final p = corner[0] as Offset;
      final dx = corner[1] as double;
      final dy = corner[2] as double;
      canvas.drawLine(p, p + Offset(len * dx, 0), paint);
      canvas.drawLine(p, p + Offset(0, len * dy), paint);
    }
  }

  @override
  bool shouldRepaint(_GuidePainter old) =>
      old.color != color || old.shape != shape;
}
