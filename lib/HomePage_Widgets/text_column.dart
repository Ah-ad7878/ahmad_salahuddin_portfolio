import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'hero_action_button.dart';

class HeroTextColumn extends StatelessWidget {
  final bool isMobile;
  final bool isTablet;
  final Animation<double> tagFade;
  final Animation<double> titleFade;
  final Animation<Offset> titleSlide;
  final Animation<double> descFade;
  final Animation<double> buttonsFade;
  final VoidCallback onViewWorkTap;
  final VoidCallback? onDownloadResumeTap;

  const HeroTextColumn({
    super.key,
    required this.isMobile,
    required this.isTablet,
    required this.tagFade,
    required this.titleFade,
    required this.titleSlide,
    required this.descFade,
    required this.buttonsFade,
    required this.onViewWorkTap,
    this.onDownloadResumeTap,
  });

  Future<void> _handleDownloadResume() async {
    const String resumeUrl =
        'https://drive.google.com/file/d/1uAp_or5D5qqT0ja6qEg_PYaoTI43yCDP/view?usp=sharing';
    final Uri uri = Uri.parse(resumeUrl);

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
      webOnlyWindowName: '_blank',
    );
  }

  @override
  Widget build(BuildContext context) {
    final double headlineSize = isMobile ? 38 : (isTablet ? 50 : 62);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeTransition(
          opacity: tagFade,
          child: Text(
            'MOBILE APP DEVELOPER (FLUTTER & ANDROID) · BAHAWALPUR',
            style: GoogleFonts.plusJakartaSans(
              fontSize: isMobile ? 11 : 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
              color: AppThemes.secondaryText,
            ),
          ),
        ),
        const SizedBox(height: 18),
        FadeTransition(
          opacity: titleFade,
          child: SlideTransition(
            position: titleSlide,
            child: Text(
              'I design and build\ndigital products\npeople enjoy using.',
              style: GoogleFonts.plusJakartaSans(
                fontSize: headlineSize,
                fontWeight: FontWeight.w800,
                height: 1.08,
                letterSpacing: -1.5,
                color: AppThemes.primaryText,
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),
        FadeTransition(
          opacity: descFade,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              'Software Engineering student crafting high-performance Flutter and native Android applications with clean architecture, Firebase backends, and thoughtful animations.',
              style: GoogleFonts.plusJakartaSans(
                fontSize: isMobile ? 15 : 16.5,
                fontWeight: FontWeight.w400,
                height: 1.6,
                color: AppThemes.secondaryText,
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        FadeTransition(
          opacity: buttonsFade,
          child: Wrap(
            spacing: 14,
            runSpacing: 12,
            children: [
              HeroActionButton(
                label: 'View selected work',
                isPrimary: true,
                onTap: onViewWorkTap,
              ),
              HeroActionButton(
                label: 'Download résumé',
                isPrimary: false,
                onTap: onDownloadResumeTap ?? _handleDownloadResume,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
