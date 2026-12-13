import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:ahmad_salahuddin_portfolio/classes/project_items.dart';
import 'package:ahmad_salahuddin_portfolio/work_page_Widgets/project_card.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class SelectedWorkSection extends StatelessWidget {
  final List<ProjectItem> projects;

  const SelectedWorkSection({
    super.key,
    this.projects = ProjectItem.ahmadProjects,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final bool isMobile = width < 700;
    final bool isTablet = width >= 700 && width < 1050;

    final int crossAxisCount = isMobile ? 1 : (isTablet ? 2 : 3);
    final double spacing = isMobile ? 28 : 26;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : (isTablet ? 40 : 72),
        vertical: isMobile ? 36 : 64,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    'Selected work',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: isMobile ? 26 : 32,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.8,
                      color: AppThemes.primaryText,
                    ),
                  ),
                  Text(
                    '2025 – 2026',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppThemes.secondaryText,
                    ),
                  ),
                ],
              ),

              SizedBox(height: isMobile ? 24 : 34),
              LayoutBuilder(
                builder: (context, constraints) {
                  final totalSpacing = spacing * (crossAxisCount - 1);
                  final cardWidth =
                      (constraints.maxWidth - totalSpacing) / crossAxisCount;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: isMobile ? 34 : 42,
                    children: List.generate(projects.length, (index) {
                      return SizedBox(
                        width: cardWidth,
                        child: ProjectCard(
                          project: projects[index],
                          index: index,
                        ),
                      );
                    }),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
