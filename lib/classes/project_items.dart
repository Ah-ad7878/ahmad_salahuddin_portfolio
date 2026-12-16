import 'package:material_ui/material_ui.dart';

class ProjectItem {
  final String title;
  final String year;
  final String category;
  final Color coverColor;
  final Color accentTextColor;
  final String githubUrl;
  final String? coverImageAsset;

  const ProjectItem({
    required this.title,
    required this.year,
    required this.category,
    required this.coverColor,
    required this.accentTextColor,
    required this.githubUrl,
    this.coverImageAsset,
  });

  static const List<ProjectItem> ahmadProjects = [
    ProjectItem(
      title: 'SmartNote Vault',
      year: '2026',
      category: 'Native Android · Cloud & OCR',
      coverColor: Color(0xFFD8E2DF),
      accentTextColor: Color(0xFF224038),
      githubUrl: 'https://github.com/Ah-ad7878/Notepad',
      coverImageAsset: 'assets/images/notepad.png',
    ),
    ProjectItem(
      title: 'DukaanScan',
      year: '2026',
      category: 'Flutter · Retail & AI Ledger',
      coverColor: Color(0xFFE6D9CE),
      accentTextColor: Color(0xFF5A4636),
      githubUrl:
          'https://github.com/Ah-ad7878/DukaanScan-App/tree/main/dukan_scan',
      coverImageAsset: 'assets/images/dukaan.jpeg',
    ),
    ProjectItem(
      title: 'Rickshaw Rush',
      year: '2026',
      category: 'Pure Flutter · 2D Arcade Game',
      coverColor: Color(0xFFDCDEEC),
      accentTextColor: Color(0xFF3A3E59),
      githubUrl: 'https://github.com/Ah-ad7878/rickshaw_rush_game',
      coverImageAsset: 'assets/images/game.png',
    ),
    ProjectItem(
      title: 'Smart Calculator',
      year: '2026',
      category: 'Native Android · Utility & UI',
      coverColor: Color(0xFFE2DEC5),
      accentTextColor: Color(0xFF4B472E),
      githubUrl: 'https://github.com/Ah-ad7878/calculater',
      coverImageAsset: 'assets/images/calculator.jpeg',
    ),

    ProjectItem(
      title: 'Battery Manager',
      year: '2025',
      category: 'Native Android · Utility & UI',
      coverColor: Color(0xFFE2DEC5),
      accentTextColor: Color(0xFF4B472E),
      githubUrl: 'https://github.com/Ah-ad7878/BatteryManager',
      coverImageAsset: 'assets/images/battery.png',
    ),

    ProjectItem(
      title: 'Tic Tac Toe',
      year: '2025',
      category: 'Native Android · Utility & UI',
      coverColor: Color(0xFFE2DEC5),
      accentTextColor: Color(0xFF4B472E),
      githubUrl: 'https://github.com/Ah-ad7878/TicTacToe',
      coverImageAsset: 'assets/images/game_two.png',
    ),
  ];
}
