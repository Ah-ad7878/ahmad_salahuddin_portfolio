import 'package:ahmad_salahuddin_portfolio/HomePage_Widgets/text_column.dart';
import 'package:material_ui/material_ui.dart';

import 'hero_arch_frame.dart';

class HeroSection extends StatefulWidget {
  final VoidCallback onViewWorkTap;
  final VoidCallback onDownloadResumeTap;
  final String? profileImageAsset;

  const HeroSection({
    super.key,
    required this.onViewWorkTap,
    required this.onDownloadResumeTap,
    this.profileImageAsset,
  });

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _tagFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _titleFade;
  late final Animation<double> _descFade;
  late final Animation<double> _buttonsFade;
  late final Animation<double> _archScale;
  late final Animation<double> _archFade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );

    _tagFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
    );
    _titleFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.15, 0.6, curve: Curves.easeOut),
    );
    _titleSlide = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.15, 0.65, curve: Curves.easeOutCubic),
          ),
        );
    _descFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 0.8, curve: Curves.easeOut),
    );
    _buttonsFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.5, 0.95, curve: Curves.easeOut),
    );
    _archFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.25, 0.85, curve: Curves.easeOut),
    );
    _archScale = Tween<double>(begin: 0.94, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.25, 0.9, curve: Curves.easeOutCubic),
      ),
    );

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
    final bool isMobile = width < 700;
    final bool isTablet = width >= 700 && width < 1050;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : (isTablet ? 40 : 72),
        vertical: isMobile ? 28 : 56,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: isMobile || isTablet
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: HeroArchFrame(
                        archWidth: isMobile ? 260 : 320,
                        archFade: _archFade,
                        archScale: _archScale,
                        profileImageAsset: widget.profileImageAsset,
                      ),
                    ),
                    const SizedBox(height: 36),
                    HeroTextColumn(
                      isMobile: isMobile,
                      isTablet: isTablet,
                      tagFade: _tagFade,
                      titleFade: _titleFade,
                      titleSlide: _titleSlide,
                      descFade: _descFade,
                      buttonsFade: _buttonsFade,
                      onViewWorkTap: widget.onViewWorkTap,
                      onDownloadResumeTap: widget.onDownloadResumeTap,
                    ),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 6,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 48),
                        child: HeroTextColumn(
                          isMobile: false,
                          isTablet: false,
                          tagFade: _tagFade,
                          titleFade: _titleFade,
                          titleSlide: _titleSlide,
                          descFade: _descFade,
                          buttonsFade: _buttonsFade,
                          onViewWorkTap: widget.onViewWorkTap,
                          onDownloadResumeTap: widget.onDownloadResumeTap,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: HeroArchFrame(
                          archWidth: 350,
                          archFade: _archFade,
                          archScale: _archScale,
                          profileImageAsset: widget.profileImageAsset,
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
