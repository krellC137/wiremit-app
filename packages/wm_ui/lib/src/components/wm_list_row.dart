import 'package:material_ui/material_ui.dart';
import '../tokens/colors.dart';
import '../tokens/layout.dart';
import '../tokens/typography.dart';

class WmAvatar extends StatelessWidget {
  const WmAvatar({super.key, required this.initials});

  final String initials;

  @override
  Widget build(BuildContext context) {
    final c = context.wm;
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: c.surfaceMuted, shape: BoxShape.circle),
      child: Text(
        initials,
        style: WmText.caption.copyWith(
          color: c.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class WmListRow extends StatefulWidget {
  const WmListRow({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  State<WmListRow> createState() => _WmListRowState();
}

class _WmListRowState extends State<WmListRow> {
  bool _pressed = false;

  void _setPressed(bool v) {
    if (widget.onTap != null) setState(() => _pressed = v);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.wm;

    final row = Row(
      children: [
        if (widget.leading != null) ...[
          widget.leading!,
          const SizedBox(width: WmSpace.md),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.title, style: WmText.body),
              if (widget.subtitle != null)
                Text(
                  widget.subtitle!,
                  style: WmText.caption.copyWith(color: c.textSecondary),
                ),
            ],
          ),
        ),
        if (widget.trailing != null) ...[
          const SizedBox(width: WmSpace.md),
          widget.trailing!,
        ],
      ],
    );

    return MergeSemantics(
      child: Semantics(
        button: widget.onTap != null,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) => _setPressed(true),
          onTapUp: (_) => _setPressed(false),
          onTapCancel: () => _setPressed(false),
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: WmMotion.of(context),
            curve: WmMotion.curve,
            constraints: const BoxConstraints(minHeight: WmSize.touchTarget),
            padding: const EdgeInsets.symmetric(vertical: WmSpace.sm),
            color: _pressed ? c.surfaceMuted : const Color(0x00000000),
            child: row,
          ),
        ),
      ),
    );
  }
}
