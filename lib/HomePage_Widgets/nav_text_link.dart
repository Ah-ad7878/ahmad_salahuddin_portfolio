import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class NavTextLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const NavTextLink({super.key, required this.label, required this.onTap});

  @override
  State<NavTextLink> createState() => NavTextLinkState();
}

class NavTextLinkState extends State<NavTextLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 180),
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14.5,
            fontWeight: _hovered ? FontWeight.w700 : FontWeight.w500,
            color: _hovered ? AppThemes.forestGreen : AppThemes.primaryText,
          ),
          child: Text(widget.label),
        ),
      ),
    );
  }
}
