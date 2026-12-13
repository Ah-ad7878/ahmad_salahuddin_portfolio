import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class PillContactButton extends StatefulWidget {
  final VoidCallback onTap;
  final bool compact;

  const PillContactButton({
    super.key,
    required this.onTap,
    this.compact = false,
  });

  @override
  State<PillContactButton> createState() => PillContactButtonState();
}

class PillContactButtonState extends State<PillContactButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          // ignore: deprecated_member_use
          transform: Matrix4.identity()..translate(0.0, _hovered ? -2.0 : 0.0),
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? 16 : 22,
            vertical: widget.compact ? 10 : 12,
          ),
          decoration: BoxDecoration(
            color: _hovered ? const Color(0xFF19302A) : AppThemes.forestGreen,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Text(
            'Get in touch',
            style: GoogleFonts.plusJakartaSans(
              fontSize: widget.compact ? 13 : 14,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
