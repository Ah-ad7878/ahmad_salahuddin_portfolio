import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AboutBio extends StatelessWidget {
  final bool isMobile;
  final String? profileAssets;

  const AboutBio({super.key, required this.isMobile, this.profileAssets});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: isMobile ? 88 : 104,
          height: isMobile ? 88 : 104,
          decoration: BoxDecoration(
            color: const Color(0xFFD8E2DF),
            shape: BoxShape.circle,
            border: Border.all(
              color: AppThemes.forestGreen.withValues(alpha: 0.15),
              width: 2,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: profileAssets != null
              ? Image.asset(
                  profileAssets!,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                )
              : Center(
                  child: Icon(
                    Icons.person_outline_rounded,
                    size: isMobile ? 38 : 44,
                    color: AppThemes.forestGreen,
                  ),
                ),
        ),

        SizedBox(height: 24),
        Text(
          'About',
          style: GoogleFonts.plusJakartaSans(
            fontSize: isMobile ? 30 : 40,
            fontWeight: .w800,
            color: AppThemes.primaryText,
            letterSpacing: -1.1,
          ),
        ),

        const SizedBox(height: 20),

        // Paragraph 1
        Text(
          'I am a Software Engineering student at The Islamia University of Bahawalpur (IUB) and a mobile app developer specializing in Flutter and native Android.',
          style: GoogleFonts.plusJakartaSans(
            fontSize: isMobile ? 15 : 16.5,
            height: 1.65,
            color: AppThemes.secondaryText,
          ),
        ),
        const SizedBox(height: 16),

        // Paragraph 2
        Text(
          'From architecting cloud-synced Firebase apps and OCR tools to publishing production releases on Google Play Console and APPSONS, I focus on clean code, responsive interfaces, and smooth animations.',
          style: GoogleFonts.plusJakartaSans(
            fontSize: isMobile ? 15 : 16.5,
            height: 1.65,
            color: AppThemes.secondaryText,
          ),
        ),
      ],
    );
  }
}
