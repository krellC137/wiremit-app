import 'package:material_ui/material_ui.dart';
import '../tokens/colors.dart';
import '../tokens/layout.dart';
import '../tokens/typography.dart';

enum WmButtonKind { primary, secondary, text }

class WmButton extends StatefulWidget {
  const WmButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.kind = WmButtonKind.primary,
    this.loading = false,
    this.semanticLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final WmButtonKind kind;
  final bool loading;
  final String? semanticLabel;

  @override
  State<WmButton> createState() => _WmButtonState();
}

class _WmButtonState extends State<WmButton> {
  bool _pressed = false;

  bool get _enabled => widget.onPressed != null;

  bool get _tappable => _enabled && !widget.loading;

  void _setPressed(bool v) {
    if (_tappable) setState(() => _pressed = v);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.wm;
    final isText = widget.kind == WmButtonKind.text;

    final Color fill;
    final Color textColor;
    Color? border;

    switch (widget.kind) {
      case WmButtonKind.primary:
        fill = !_enabled
            ? c.surfaceMuted
            : (_pressed ? c.primaryPressed : c.primary);
        textColor = _enabled ? c.onPrimary : c.textSecondary;
      case WmButtonKind.secondary:
        fill = _pressed ? c.surfaceMuted : const Color(0x00000000);
        textColor = _enabled ? c.primary : c.textSecondary;
        border = _enabled ? c.borderStrong : c.border;
      case WmButtonKind.text:
        fill = _pressed ? c.surfaceMuted : const Color(0x00000000);
        textColor = _enabled ? c.primary : c.textSecondary;
    }

    final content = widget.loading
        ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2.5, color: textColor),
          )
        : Text(
            widget.label,
            style: WmText.button.copyWith(color: textColor),
            textAlign: TextAlign.center,
          );

    return Semantics(
      button: true,
      enabled: _tappable,
      label: widget.semanticLabel ?? widget.label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        onTap: _tappable ? widget.onPressed : null,
        child: AnimatedContainer(
          duration: WmMotion.of(context),
          curve: WmMotion.curve,
          constraints: BoxConstraints(
            minHeight: isText ? WmSize.touchTarget : WmSize.button,
            minWidth: WmSize.touchTarget,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: WmSpace.xl,
            vertical: WmSpace.sm,
          ),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(WmRadius.pill),
            border: border == null ? null : Border.all(color: border, width: 1.5),
          ),
          child: content,
        ),
      ),
    );
  }
}
