import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme.dart';

class VideoButton extends StatelessWidget {
  const VideoButton(this.url, {super.key});
  final Uri url;

  Future<void> _open(BuildContext context) async {
    try {
      if (await launchUrl(url, mode: LaunchMode.externalApplication)) return;
    } on Exception {
      // A browser or video handler may be unavailable on the device.
    }
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Could not open YouTube.')));
    }
  }

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    style: OutlinedButton.styleFrom(
      side: const BorderSide(color: line),
      backgroundColor: Colors.white,
      foregroundColor: ink,
      minimumSize: const Size(0, 46),
    ),
    icon: const Icon(Icons.smart_display_rounded, color: Color(0xffcd302c)),
    label: const Text('Watch on YouTube'),
    onPressed: () => _open(context),
  );
}
