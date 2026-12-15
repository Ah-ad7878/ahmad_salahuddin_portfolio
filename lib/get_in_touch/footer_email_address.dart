import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class FooterEmailPill extends StatefulWidget {
  final String email;

  const FooterEmailPill({super.key, this.email = 'ahmadsalahuddiin@gmail.com'});

  @override
  State<FooterEmailPill> createState() => _FooterEmailPillState();
}

class _FooterEmailPillState extends State<FooterEmailPill> {
  bool _hovered = false;

  Future<void> _handleEmailTap() async {
    await Clipboard.setData(ClipboardData(text: widget.email));

    if (mounted) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Email copied to clipboard: ${widget.email}'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppThemes.primaryText,
          duration: const Duration(seconds: 3),
        ),
      );
    }

    final uri = Uri(scheme: 'mailto', path: widget.email);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final bool isMobile = width < 600;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: _handleEmailTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          // ignore: deprecated_member_use
          transform: Matrix4.identity()..translate(0.0, _hovered ? -3.0 : 0.0),
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 22 : 28,
            vertical: isMobile ? 14 : 16,
          ),
          decoration: BoxDecoration(
            color: _hovered ? const Color(0xFFF6F5F0) : Colors.white,
            borderRadius: BorderRadius.circular(50),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  widget.email,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: isMobile ? 13.5 : 15,
                    fontWeight: FontWeight.w600,
                    color: AppThemes.forestGreen,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.north_east_rounded,
                size: 16,
                color: AppThemes.forestGreen,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
