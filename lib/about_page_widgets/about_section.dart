import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:ahmad_salahuddin_portfolio/about_page_widgets/about_bio.dart';
import 'package:ahmad_salahuddin_portfolio/about_page_widgets/about_service_list.dart';
import 'package:ahmad_salahuddin_portfolio/about_page_widgets/tools_wrap.dart';
import 'package:material_ui/material_ui.dart';

class AboutSection extends StatefulWidget {
  final String? profileImageAsset;

  const AboutSection({super.key, this.profileImageAsset});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final bool isMobile = width < 800;
    final bool isTablet = width >= 800 && width < 1100;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : (isTablet ? 40 : 72),
        vertical: isMobile ? 40 : 72,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              Divider(
                color: AppThemes.borderSubtle.withValues(alpha: 0.8),
                height: 1,
                thickness: 1,
              ),
              SizedBox(height: isMobile ? 40 : 64),
              FadeTransition(
                opacity: _fadeAnim,
                child: SlideTransition(
                  position: _slideAnim,
                  child: isMobile
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AboutBio(
                              isMobile: true,
                              profileAssets: widget.profileImageAsset,
                            ),
                            const SizedBox(height: 44),
                            const AboutServiceList(isMobile: true),
                            const SizedBox(height: 36),
                            const AboutToolsWrap(),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 5,
                              child: Padding(
                                padding: const EdgeInsets.only(right: 64),
                                child: AboutBio(
                                  isMobile: false,
                                  profileAssets: widget.profileImageAsset,
                                ),
                              ),
                            ),
                            const Expanded(
                              flex: 5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AboutServiceList(isMobile: false),
                                  SizedBox(height: 36),
                                  AboutToolsWrap(),
                                ],
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
