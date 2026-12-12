import 'package:material_ui/material_ui.dart';
import '../tokens/colors.dart';
import '../tokens/layout.dart';
import '../tokens/typography.dart';

class WmCardTile extends StatelessWidget {
  const WmCardTile({
    super.key,
    required this.name,
    required this.maskedNumber,
    this.trailing,
    this.onTap,
  });

  final String name;
  final String maskedNumber;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.wm;

    final thumbnail = Container(
      width: 56,
      height: 36,
      decoration: BoxDecoration(
        color: c.cardArt,
        borderRadius: BorderRadius.circular(WmSpace.xs + WmSpace.xs),
      ),
    );

    return MergeSemantics(
      child: Semantics(
        button: onTap != null,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: WmSize.touchTarget),
            padding: const EdgeInsets.all(WmSpace.lg),
            decoration: BoxDecoration(
              color: c.surfaceMuted,
              borderRadius: BorderRadius.circular(WmRadius.card),
            ),
            child: Row(
              children: [
                thumbnail,
                const SizedBox(width: WmSpace.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: WmText.body),
                      Text(
                        maskedNumber,
                        style: WmText.caption.copyWith(color: c.textSecondary),
                      ),
                    ],
                  ),
                ),
                if (trailing != null) ...[
                  const SizedBox(width: WmSpace.md),
                  trailing!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
