import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class HeroArchFrame extends StatelessWidget {
  final double archWidth;
  final Animation<double> archFade;
  final Animation<double> archScale;
  final String? profileImageAsset;

  const HeroArchFrame({
    super.key,
    required this.archWidth,
    required this.archFade,
    required this.archScale,
    this.profileImageAsset,
  });

  @override
  Widget build(BuildContext context) {
    final double archHeight = archWidth * 1.18;

    return FadeTransition(
      opacity: archFade,
      child: ScaleTransition(
        scale: archScale,
        child: Container(
          width: archWidth,
          height: archHeight,
          decoration: BoxDecoration(
            color: AppThemes.archSage,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(archWidth / 2),
              topRight: Radius.circular(archWidth / 2),
              bottomLeft: const Radius.circular(14),
              bottomRight: const Radius.circular(14),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: profileImageAsset != null
              ? Image.asset(profileImageAsset!, fit: BoxFit.cover)
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.person_outline_rounded,
                      size: archWidth * 0.24,
                      color: AppThemes.forestGreen,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Profile photo',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppThemes.forestGreen,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
