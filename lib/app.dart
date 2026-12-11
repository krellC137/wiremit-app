import 'package:material_ui/material_ui.dart';
import 'package:wm_ui/wm_ui.dart';
import 'features/gallery/gallery_screen.dart';

class WiremitApp extends StatelessWidget {
  const WiremitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wiremit',
      debugShowCheckedModeBanner: false,
      theme: WmTheme.light(),
      darkTheme: WmTheme.dark(),
      themeMode: ThemeMode.system,
      home: const GalleryScreen(),
    );
  }
}
