import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AboutServiceList extends StatelessWidget {
  final bool isMobile;

  const AboutServiceList({super.key, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    List<String> services = [
      'Flutter Cross-Platform App Development',
      'Native Android Development (Java & XML)',
      'Firebase & REST API Backend Integration',
      'UI/UX Design & Custom Animations',
      'DataBase',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Services',
          style: GoogleFonts.plusJakartaSans(
            letterSpacing: -0.3,
            fontSize: 18,
            color: AppThemes.primaryText,
            fontWeight: .w800,
          ),
        ),

        const SizedBox(height: 10),
        ...services.map(
          (service) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Text(
                  service,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: isMobile ? 14.5 : 15.5,
                    fontWeight: FontWeight.w500,
                    color: AppThemes.primaryText,
                  ),
                ),
              ),
              Divider(
                color: AppThemes.borderSubtle.withValues(alpha: 0.8),
                height: 1,
                thickness: 1,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
