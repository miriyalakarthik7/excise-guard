import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:excise_guard/theme/app_theme.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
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
    final l10n = AppLocalizations.of(context)!;
    final List<Map<String, dynamic>> reports = [
      {
        'title': 'A.P. Excise Act, 1968',
        'subtitle': 'Law Document',
        'icon': Icons.gavel_rounded,
        'color': const Color(0xFFE8F5E9),
        'iconColor': AppTheme.primaryGreen,
      },
      {
        'title': 'Public Nuisance & Drunken Behavior',
        'subtitle': 'Legal Guidelines',
        'icon': Icons.description_outlined,
        'color': const Color(0xFFE8F5E9),
        'iconColor': AppTheme.primaryGreen,
      },
      {
        'title': 'Alcohol Selling Laws & Legal Notices',
        'subtitle': 'Regulations',
        'icon': Icons.description_outlined,
        'color': const Color(0xFFE8F5E9),
        'iconColor': AppTheme.primaryGreen,
      },
      {
        'title': 'Excise Stations & Communities',
        'subtitle': 'Directory',
        'icon': Icons.description_outlined,
        'color': const Color(0xFFE8F5E9),
        'iconColor': AppTheme.primaryGreen,
      },
      {
        'title': l10n.officialHelpLines,
        'subtitle': 'Helpline',
        'icon': Icons.headset_mic_outlined,
        'color': const Color(0xFFE8F5E9),
        'iconColor': AppTheme.primaryGreen,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(l10n.lawReports),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        itemCount: reports.length,
        itemBuilder: (context, index) {
          final item = reports[index];
          
          final Animation<Offset> slideAnimation = Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(
            CurvedAnimation(
              parent: _controller,
              curve: Interval(
                (index / reports.length) * 0.5,
                1.0,
                curve: Curves.easeOutQuart,
              ),
            ),
          );

          final Animation<double> fadeAnimation = Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).animate(
            CurvedAnimation(
              parent: _controller,
              curve: Interval(
                (index / reports.length) * 0.5,
                1.0,
                curve: Curves.easeIn,
              ),
            ),
          );

          return SlideTransition(
            position: slideAnimation,
            child: FadeTransition(
              opacity: fadeAnimation,
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(12),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                  border: Border.all(color: Colors.grey.shade300, width: 1),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  leading: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: item['color'],
                      shape: BoxShape.circle,
                    ),
                    child: Icon(item['icon'], color: item['iconColor'], size: 28),
                  ),
                  title: Text(
                    item['title'],
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                  ),
                  subtitle: Text(
                    item['subtitle'],
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                  ),
                  trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
