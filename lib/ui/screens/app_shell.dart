import 'package:flutter/material.dart';
import 'package:study_planner/l10n/app_localizations.dart';
import 'package:study_planner/ui/screens/calendar_screen.dart';
import 'package:study_planner/ui/screens/home_screen.dart';
import 'package:study_planner/ui/screens/settings_screen.dart';
import 'package:study_planner/ui/screens/stats_screen.dart';
import 'package:study_planner/ui/theme/colors.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  static const List<Widget> _screens = <Widget>[
    HomeScreen(),
    CalendarScreen(),
    StatsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final AppLocalizations? l10n = AppLocalizations.of(context);

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppColors.border),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 18,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: _currentIndex,
              showSelectedLabels: true,
              showUnselectedLabels: true,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              items: <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: const Icon(Icons.home_outlined, size: 22),
                  activeIcon: const Icon(Icons.home_rounded, size: 22, color: AppColors.primaryStrong),
                  label: l10n?.homeTodayClassTitle.split(' ').first ?? 'Home',
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.calendar_today_outlined, size: 22),
                  activeIcon: const Icon(Icons.calendar_today_rounded, size: 22, color: AppColors.primaryStrong),
                  label: l10n?.taskFieldDate ?? 'Calendar',
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.bar_chart_outlined, size: 22),
                  activeIcon: const Icon(Icons.bar_chart_rounded, size: 22, color: AppColors.primaryStrong),
                  label: l10n?.statsTitle ?? 'Stats',
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.settings_outlined, size: 22),
                  activeIcon: const Icon(Icons.settings, size: 22, color: AppColors.primaryStrong),
                  label: l10n?.settingsTitle ?? 'Settings',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
