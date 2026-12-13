import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:ahmad_salahuddin_portfolio/HomePage_Widgets/nav_pills_buttons.dart';
import 'package:ahmad_salahuddin_portfolio/HomePage_Widgets/nav_text_link.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class NavBarClass extends StatelessWidget {
  final VoidCallback onWorkTap;
  final VoidCallback onAboutTap;
  final VoidCallback onContentTap;

  const NavBarClass({
    super.key,
    required this.onAboutTap,
    required this.onContentTap,
    required this.onWorkTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final bool isMobile = width < 700;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : (width < 1100 ? 40 : 72),
        vertical: isMobile ? 18 : 26,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 1200),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'AHMAD SALAHUDDIN',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: isMobile ? 14 : 15,
                  fontWeight: .w800,
                  letterSpacing: 0.8,
                  color: AppThemes.primaryText,
                ),
              ),

              if (isMobile)
                Row(
                  children: [
                    PillContactButton(onTap: onContentTap, compact: true),
                    SizedBox(width: 8),
                    PopupMenuButton<String>(
                      icon: Icon(
                        Icons.menu_rounded,
                        color: AppThemes.primaryText,
                      ),
                      color: AppThemes.background,
                      onSelected: (value) {
                        if (value == 'work') onWorkTap();
                        if (value == 'about') onAboutTap();
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(value: 'work', child: Text('Work')),
                        const PopupMenuItem(
                          value: 'about',
                          child: Text('About'),
                        ),
                      ],
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    NavTextLink(label: 'Work', onTap: onWorkTap),
                    const SizedBox(width: 32),
                    NavTextLink(label: 'About', onTap: onAboutTap),
                    const SizedBox(width: 32),
                    PillContactButton(onTap: onContentTap),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
