import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class FooterSocialLink extends StatefulWidget {
  final String label;
  final String url;

  const FooterSocialLink({super.key, required this.label, required this.url});

  @override
  State<FooterSocialLink> createState() => _FooterSocialLinkState();
}

class _FooterSocialLinkState extends State<FooterSocialLink> {
  bool _hovered = false;

  Future<void> openUrl() async {
    final uri = Uri.parse(widget.url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, webOnlyWindowName: '_blank');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),

      child: GestureDetector(
        onTap: openUrl,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 180),
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13.5,
            fontWeight: _hovered ? FontWeight.w700 : FontWeight.w500,
            color: _hovered
                ? Colors.white
                : Colors.white.withValues(alpha: 0.78),
          ),
          child: Text(widget.label),
        ),
      ),
    );
  }
}
