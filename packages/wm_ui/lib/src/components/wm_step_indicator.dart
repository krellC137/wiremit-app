import 'package:material_ui/material_ui.dart';
import '../tokens/colors.dart';
import '../tokens/layout.dart';
import '../tokens/typography.dart';

class WmStepIndicator extends StatelessWidget {
  const WmStepIndicator({
    super.key,
    required this.current,
    required this.total,
    required this.label,
  });

  final int current;
  final int total;
  final String label;

  @override
  Widget build(BuildContext context) {
    final c = context.wm;
    final text = 'Step $current of $total: $label';

    return Semantics(
      label: text,
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              for (var i = 1; i <= total; i++) ...[
                Expanded(
                  child: AnimatedContainer(
                    duration: WmMotion.of(context),
                    curve: WmMotion.curve,
                    height: WmSpace.xs,
                    decoration: BoxDecoration(
                      color: i <= current ? c.primary : c.border,
                      borderRadius: BorderRadius.circular(WmRadius.pill),
                    ),
                  ),
                ),
                if (i < total) const SizedBox(width: WmSpace.sm),
              ],
            ],
          ),
          const SizedBox(height: WmSpace.sm),
          Text(text, style: WmText.caption.copyWith(color: c.textSecondary)),
        ],
      ),
    );
  }
}
