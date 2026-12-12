import 'package:material_ui/material_ui.dart';
import '../tokens/colors.dart';
import '../tokens/typography.dart';

class WmAmountDisplay extends StatelessWidget {
  const WmAmountDisplay({
    super.key,
    required this.text,
    this.hidden = false,
    this.currency = '',
    this.color,
    this.small = false,
  });

  final String text;
  final String currency;
  final bool hidden;
  final Color? color;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final shown = hidden ? '••••••' : text;
    final prefix = currency.isEmpty ? '' : '$currency ';

    return Semantics(
      label: hidden ? 'Amount hidden' : '$prefix$text',
      excludeSemantics: true,
      child: Text(
        '$prefix$shown',
        style: (small ? WmText.body : WmText.display).copyWith(
          color: color ?? context.wm.textPrimary,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}
