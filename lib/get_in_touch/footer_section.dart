import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:ahmad_salahuddin_portfolio/get_in_touch/footer_email_address.dart';
import 'package:ahmad_salahuddin_portfolio/get_in_touch/footer_social_link.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final bool isMobile = width < 700;
    final bool isTablet = width >= 700 && width < 1050;

    return Container(
      color: AppThemes.forestGreen,
      width: double.infinity,
      padding: EdgeInsets.only(
        left: isMobile ? 20 : (isTablet ? 40 : 72),
        right: isMobile ? 20 : (isTablet ? 40 : 72),
        top: isMobile ? 56 : 84,
        bottom: isMobile ? 36 : 44,
      ),

      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 1200),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Have a project in mind?\nLet’s talk.',
              style: GoogleFonts.plusJakartaSans(
                fontSize: isMobile ? 34 : (isTablet ? 46 : 56),
                fontWeight: FontWeight.w800,
                height: 1.1,
                letterSpacing: -1.4,
                color: Colors.white,
              ),
            ),
            SizedBox(height: isMobile ? 26 : 34),

            FooterEmailPill(email: 'ahmadsalahuddiin@gmail.com'),

            const SizedBox(height: 24),
            Divider(
              color: Colors.white.withValues(alpha: 0.16),
              height: 1,
              thickness: 1,
            ),
            const SizedBox(height: 24),

            if (isMobile)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSocialRow(),
                  const SizedBox(height: 18),
                  _buildCopyright(),
                ],
              )
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [_buildCopyright(), _buildSocialRow()],
              ),
          ],
        ),
      ),
    );
  }
}

Widget _buildCopyright() {
  return Text(
    '© 2026 Ahmad Salahuddin',
    style: GoogleFonts.plusJakartaSans(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: Colors.white.withValues(alpha: 0.72),
    ),
  );
}

Widget _buildSocialRow() {
  return Wrap(
    spacing: 26,
    runSpacing: 12,
    children: [
      FooterSocialLink(
        label: 'LinkedIn',
        url: 'https://www.linkedin.com/in/ahmad-salahuddiin/',
      ),
      FooterSocialLink(
        label: 'YouTube',
        url: 'https://youtube.com/@homegoogletv-s2w6t?si=n1HlWADKDISXIIiE',
      ),
      FooterSocialLink(label: 'GitHub', url: 'https://github.com/Ah-ad7878'),
    ],
  );
}
