import 'package:ahmad_salahuddin_portfolio/HomePage_Widgets/role_text_colum.dart';
import 'package:ahmad_salahuddin_portfolio/Theme/App_themes.dart';
import 'package:ahmad_salahuddin_portfolio/HomePage_Widgets/nav_bar.dart';
import 'package:ahmad_salahuddin_portfolio/about_page_widgets/about_section.dart';
import 'package:ahmad_salahuddin_portfolio/get_in_touch/footer_section.dart';
import 'package:ahmad_salahuddin_portfolio/work_page_Widgets/selected_work_section.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MYApp());
}

class MYApp extends StatefulWidget {
  const MYApp({super.key});

  @override
  State<MYApp> createState() => _MYAppState();
}

class _MYAppState extends State<MYApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ahmad Salahuddin - Mobile App Developer',
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme,
      home: PortfolioHomePage(),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final GlobalKey _workKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _getInTouchKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: Duration(microseconds: 1200),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            NavBarClass(
              onAboutTap: () => _scrollToSection(_aboutKey),
              onContentTap: () => _scrollToSection(_getInTouchKey),
              onWorkTap: () => _scrollToSection(_workKey),
            ),

            HeroSection(
              onViewWorkTap: () => _scrollToSection(_workKey),
              onDownloadResumeTap: () {},
              profileImageAsset: 'assets/images/Ahmad.png',
            ),

            SelectedWorkSection(key: _workKey),
            AboutSection(
              key: _aboutKey,
              profileImageAsset: 'assets/images/Ahmad.png',
            ),

            FooterSection(key: _getInTouchKey),
          ],
        ),
      ),
    );
  }
}
