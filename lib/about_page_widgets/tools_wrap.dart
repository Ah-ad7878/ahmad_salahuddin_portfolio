import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutToolsWrap extends StatelessWidget {
  const AboutToolsWrap({super.key});

  static const List<String> _tools = [
    'Flutter',
    'Dart',
    'Java',
    'Android Studio',
    'Firebase',
    'REST APIs',
    'Git & GitHub',
    'Figma',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tools',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
            color: AppThemes.primaryText,
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _tools
              .map(
                (tool) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppThemes.borderSubtle.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(color: AppThemes.borderSubtle, width: 1),
                  ),
                  child: Text(
                    tool,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppThemes.primaryText,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
