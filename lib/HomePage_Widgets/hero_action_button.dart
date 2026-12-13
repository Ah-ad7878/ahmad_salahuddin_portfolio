import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class HeroActionButton extends StatefulWidget {
  final String label;
  final bool isPrimary;
  final VoidCallback onTap;

  const HeroActionButton({
    super.key,
    required this.label,
    required this.isPrimary,
    required this.onTap,
  });

  @override
  State<HeroActionButton> createState() => _HeroActionButtonState();
}

class _HeroActionButtonState extends State<HeroActionButton> {
  bool _hovered = false;

  Null get x => null;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),

      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          // ignore: deprecated_member_use
          transform: Matrix4.identity()..translate(0.0, _hovered ? -2.0 : 0.0),
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 15),
          decoration: BoxDecoration(
            color: widget.isPrimary
                ? (_hovered ? AppThemes.forestGreen : AppThemes.primaryText)
                : (_hovered
                      ? AppThemes.primaryText.withValues(alpha: 0.05)
                      : Colors.transparent),

            borderRadius: BorderRadius.circular(50),
            border: widget.isPrimary
                ? null
                : Border.all(color: AppThemes.borderSubtle, width: 1.2),
          ),

          child: Text(
            widget.label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: widget.isPrimary ? Colors.white : AppThemes.primaryText,
            ),
          ),
        ),
      ),
    );
  }
}
