import 'package:material_ui/material_ui.dart';
import 'package:wm_ui/wm_ui.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.wm;
    return Scaffold(
      appBar: AppBar(title: const Text('Component gallery')),
      body: ListView(
        padding: const EdgeInsets.all(WmSpace.screen),
        children: [
          Text('Title style', style: WmText.title),
          Text('Heading style', style: WmText.heading),
          Text('Body style, the default text.', style: WmText.body),
          Text('Caption style for hints.',
              style: WmText.caption.copyWith(color: c.textSecondary)),
          const _Section('Amount display'),
          const WmAmountDisplay(currency: 'USD', text: '1,240.50'),
          const _Gap(),
          const WmAmountDisplay(currency: 'USD', text: '1,240.50', hidden: true),
          const _Section('Status chip'),
          const Wrap(
            spacing: WmSpace.sm,
            runSpacing: WmSpace.sm,
            children: [
              WmStatusChip(status: WmStatus.pending),
              WmStatusChip(status: WmStatus.paid),
              WmStatusChip(status: WmStatus.active),
              WmStatusChip(status: WmStatus.failed),
              WmStatusChip(status: WmStatus.cancelled),
            ],
          ),
          const _Section('Card tile'),
          WmCardTile(
            name: 'Wiremit Visa',
            maskedNumber: '•••• 4417',
            trailing: const WmStatusChip(
                status: WmStatus.pending, label: 'Not in wallet'),
            onTap: () {},
          ),
          const _Gap(),
          WmCardTile(
            name: 'Wiremit Visa',
            maskedNumber: '•••• 4417',
            trailing: const WmStatusChip(
                status: WmStatus.active, label: 'In wallet'),
            onTap: () {},
          ),
          const _Section('List row'),
          WmListRow(
            leading: const WmAvatar(initials: 'TM'),
            title: 'Tariro M.',
            subtitle: 'Today, 08:12',
            trailing: const Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                WmAmountDisplay(currency: 'USD', text: '100.00', small: true),
                SizedBox(height: WmSpace.xs),
                WmStatusChip(status: WmStatus.pending),
              ],
            ),
            onTap: () {},
          ),
          const WmListRow(title: 'Row without leading or trailing'),
          const _Section('Primary button'),
          WmButton(label: 'Continue', onPressed: () {}),
          const _Gap(),
          const WmButton(label: 'Disabled', onPressed: null),
          const _Gap(),
          WmButton(label: 'Loading', onPressed: () {}, loading: true),
          Padding(
            padding: const EdgeInsets.only(top: WmSpace.xs),
            child: Text('Always loading here, to show the state.',
                style: WmText.caption.copyWith(color: c.textSecondary)),
          ),
          const _Section('Secondary button'),
          WmButton(
              label: 'Cancel', onPressed: () {}, kind: WmButtonKind.secondary),
          const _Gap(),
          const WmButton(
              label: 'Disabled', onPressed: null, kind: WmButtonKind.secondary),
          const _Section('Text button'),
          WmButton(label: 'Resend code', onPressed: () {}, kind: WmButtonKind.text),
          const _Gap(),
          const WmButton(
              label: 'Disabled', onPressed: null, kind: WmButtonKind.text),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title);
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: WmSpace.xl, bottom: WmSpace.md),
        child: Text(title, style: WmText.heading),
      );
}

class _Gap extends StatelessWidget {
  const _Gap();

  @override
  Widget build(BuildContext context) => const SizedBox(height: WmSpace.md);
}
