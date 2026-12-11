import 'package:material_ui/material_ui.dart';
import 'package:wm_ui/wm_ui.dart';

/// Temporary gallery. It grows as we add components.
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
          Text('USD 1,240.50', style: WmText.display),
          const SizedBox(height: WmSpace.lg),
          Text('Title style', style: WmText.title),
          Text('Heading style', style: WmText.heading),
          Text('Body style, the default text.', style: WmText.body),
          Text('Caption style for hints.',
              style: WmText.caption.copyWith(color: c.textSecondary)),
          const SizedBox(height: WmSpace.lg),
          Container(
            height: WmSize.button,
            decoration: BoxDecoration(
              color: c.primary,
              borderRadius: BorderRadius.circular(WmRadius.pill),
            ),
            alignment: Alignment.center,
            child: Text('Primary button',
                style: WmText.button.copyWith(color: c.onPrimary)),
          ),
        ],
      ),
    );
  }
}
