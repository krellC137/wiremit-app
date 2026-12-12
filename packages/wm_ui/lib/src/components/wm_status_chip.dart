import 'package:material_ui/material_ui.dart';
import '../tokens/colors.dart';
import '../tokens/layout.dart';
import '../tokens/typography.dart';

enum WmStatus { pending, paid, active, failed, cancelled }

class WmStatusChip extends StatelessWidget {
  const WmStatusChip({super.key, required this.status, this.label});

  final WmStatus status;
  final String? label;

  String get _defaultLabel => switch (status) {
        WmStatus.pending => 'Pending',
        WmStatus.paid => 'Paid',
        WmStatus.active => 'Active',
        WmStatus.failed => 'Failed',
        WmStatus.cancelled => 'Cancelled',
      };

  @override
  Widget build(BuildContext context) {
    final c = context.wm;
    final (Color fg, Color bg) = switch (status) {
      WmStatus.pending => (c.warning, c.warningBg),
      WmStatus.paid || WmStatus.active => (c.success, c.successBg),
      WmStatus.failed => (c.error, c.errorBg),
      WmStatus.cancelled => (c.textSecondary, c.surfaceMuted),
    };
    final text = label ?? _defaultLabel;

    return Semantics(
      label: 'Status: $text',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: WmSpace.md,
          vertical: WmSpace.xs,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(WmRadius.pill),
        ),
        child: Text(
          text,
          style: WmText.caption.copyWith(color: fg, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
