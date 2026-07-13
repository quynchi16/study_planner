import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:study_planner/l10n/app_localizations.dart';
import 'package:study_planner/provider/locale_provider.dart';
import 'package:study_planner/provider/settings_provider.dart';
import 'package:study_planner/provider/task_provider.dart';
import 'package:study_planner/services/notification_service.dart';
import 'package:study_planner/ui/screens/app_shell.dart';
import 'package:study_planner/ui/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.instance.initialize();
  runApp(const StudyPlannerApp());
}

class StudyPlannerApp extends StatelessWidget {
  const StudyPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<TaskProvider>(
          create: (_) =>
              TaskProvider(notificationService: NotificationService.instance),
        ),
        ChangeNotifierProvider<SettingsProvider>(
          create: (_) => SettingsProvider(),
        ),
        ChangeNotifierProvider<LocaleProvider>(create: (_) => LocaleProvider()),
      ],
      child: Consumer2<SettingsProvider, LocaleProvider>(
        builder:
            (
              BuildContext context,
              SettingsProvider settingsProvider,
              LocaleProvider localeProvider,
              Widget? child,
            ) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                onGenerateTitle: (BuildContext context) =>
                    AppLocalizations.of(context)!.commonAppTitle,
                theme: AppTheme.light,
                darkTheme: ThemeData.dark(),
                themeMode: settingsProvider.themeMode,
                locale: localeProvider.locale,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: const AppShell(),
              );
            },
      ),
    );
  }
}
