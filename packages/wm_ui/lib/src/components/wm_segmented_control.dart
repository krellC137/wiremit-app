import 'package:material_ui/material_ui.dart';
import '../tokens/colors.dart';
import '../tokens/layout.dart';
import '../tokens/typography.dart';

class WmSegmentedControl extends StatelessWidget {
  const WmSegmentedControl({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> options;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.wm;

    return Container(
      padding: const EdgeInsets.all(WmSpace.xs),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(WmRadius.pill),
        border: Border.all(color: c.borderStrong, width: 1.5),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < options.length; i++)
              Expanded(
                child: _Segment(
                  label: options[i],
                  selected: i == selectedIndex,
                  onTap: () => onChanged(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.wm;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: WmMotion.of(context),
          curve: WmMotion.curve,
          constraints: const BoxConstraints(
            minHeight: WmSize.touchTarget - WmSpace.sm,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: WmSpace.sm,
            vertical: WmSpace.sm,
          ),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? c.primary : const Color(0x00000000),
            borderRadius: BorderRadius.circular(WmRadius.pill),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: WmText.caption.copyWith(
              color: selected ? c.onPrimary : c.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
