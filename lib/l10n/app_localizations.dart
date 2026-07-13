import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @commonAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Study Planner'**
  String get commonAppTitle;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get commonUpdate;

  /// No description provided for @commonLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get commonLanguage;

  /// No description provided for @commonEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get commonEnglish;

  /// No description provided for @commonVietnamese.
  ///
  /// In en, this message translates to:
  /// **'Vietnamese'**
  String get commonVietnamese;

  /// No description provided for @taskAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Task'**
  String get taskAddTitle;

  /// No description provided for @taskEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Task'**
  String get taskEditTitle;

  /// No description provided for @taskFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get taskFieldTitle;

  /// No description provided for @taskFieldNote.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get taskFieldNote;

  /// No description provided for @taskFieldSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get taskFieldSubject;

  /// No description provided for @taskFieldDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get taskFieldDate;

  /// No description provided for @taskFieldStartTime.
  ///
  /// In en, this message translates to:
  /// **'Start time'**
  String get taskFieldStartTime;

  /// No description provided for @taskFieldDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes)'**
  String get taskFieldDuration;

  /// No description provided for @taskFieldPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get taskFieldPriority;

  /// No description provided for @taskPriorityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get taskPriorityLow;

  /// No description provided for @taskPriorityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get taskPriorityMedium;

  /// No description provided for @taskPriorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get taskPriorityHigh;

  /// No description provided for @taskTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Title is required'**
  String get taskTitleRequired;

  /// No description provided for @taskTimeConflictError.
  ///
  /// In en, this message translates to:
  /// **'This time overlaps with another task. Please choose a different time.'**
  String get taskTimeConflictError;

  /// No description provided for @taskDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete task?'**
  String get taskDeleteConfirmTitle;

  /// No description provided for @taskDeleteConfirmContent.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get taskDeleteConfirmContent;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by title, note, subject or tags'**
  String get homeSearchHint;

  /// No description provided for @homeSortByLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get homeSortByLabel;

  /// No description provided for @homeSortByTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get homeSortByTime;

  /// No description provided for @homeSortByPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get homeSortByPriority;

  /// No description provided for @homeSortByCreatedAt.
  ///
  /// In en, this message translates to:
  /// **'Created date'**
  String get homeSortByCreatedAt;

  /// No description provided for @homeTodayClassTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Class'**
  String get homeTodayClassTitle;

  /// No description provided for @homeUpcomingTitle.
  ///
  /// In en, this message translates to:
  /// **'Coming up next'**
  String get homeUpcomingTitle;

  /// No description provided for @homeTimelineTitle.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get homeTimelineTitle;

  /// No description provided for @homeNoClassToday.
  ///
  /// In en, this message translates to:
  /// **'No class scheduled for this date'**
  String get homeNoClassToday;

  /// No description provided for @homeNoTasks.
  ///
  /// In en, this message translates to:
  /// **'No tasks found'**
  String get homeNoTasks;

  /// No description provided for @notificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Study Planner'**
  String get notificationTitle;

  /// No description provided for @notificationTask.
  ///
  /// In en, this message translates to:
  /// **'Task: {task}'**
  String notificationTask(Object task);

  /// No description provided for @notificationStartTime.
  ///
  /// In en, this message translates to:
  /// **'Starts at: {time}'**
  String notificationStartTime(Object time);

  /// No description provided for @notificationReminder.
  ///
  /// In en, this message translates to:
  /// **'Starts in 30 minutes'**
  String get notificationReminder;

  /// No description provided for @notificationSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject: {subject}'**
  String notificationSubject(Object subject);

  /// No description provided for @notificationNote.
  ///
  /// In en, this message translates to:
  /// **'Note: {note}'**
  String notificationNote(Object note);

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statsTitle;

  /// No description provided for @statsToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get statsToday;

  /// No description provided for @statsThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get statsThisWeek;

  /// No description provided for @statsDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get statsDone;

  /// No description provided for @statsPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statsPending;

  /// No description provided for @statsStudyTime.
  ///
  /// In en, this message translates to:
  /// **'Study time'**
  String get statsStudyTime;

  /// No description provided for @statsTopSubjects.
  ///
  /// In en, this message translates to:
  /// **'Top subjects (this week)'**
  String get statsTopSubjects;

  /// No description provided for @statsNoSubjectData.
  ///
  /// In en, this message translates to:
  /// **'No subject data yet'**
  String get statsNoSubjectData;

  /// No description provided for @statsMinuteShort.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get statsMinuteShort;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get settingsLanguageLabel;

  /// No description provided for @settingsOpenAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsOpenAbout;

  /// No description provided for @settingsResetData.
  ///
  /// In en, this message translates to:
  /// **'Reset all data'**
  String get settingsResetData;

  /// No description provided for @settingsResetConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset all data?'**
  String get settingsResetConfirmTitle;

  /// No description provided for @settingsResetConfirmContent.
  ///
  /// In en, this message translates to:
  /// **'This will delete all saved tasks on this device.'**
  String get settingsResetConfirmContent;

  /// No description provided for @settingsResetSuccess.
  ///
  /// In en, this message translates to:
  /// **'All data has been reset.'**
  String get settingsResetSuccess;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// No description provided for @aboutGroupLabel.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get aboutGroupLabel;

  /// No description provided for @aboutGroupValue.
  ///
  /// In en, this message translates to:
  /// **'Group 4'**
  String get aboutGroupValue;

  /// No description provided for @aboutMembersLabel.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get aboutMembersLabel;

  /// No description provided for @aboutMembersValue.
  ///
  /// In en, this message translates to:
  /// **'Do Quynh Chi - 23010618\nDo Van Khanh - 23013929\nBui Van Khoa - 23012842'**
  String get aboutMembersValue;

  /// No description provided for @aboutVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get aboutVersionLabel;

  /// No description provided for @aboutVersionValue.
  ///
  /// In en, this message translates to:
  /// **'1.0.0'**
  String get aboutVersionValue;

  /// No description provided for @aboutGithubLabel.
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get aboutGithubLabel;

  /// No description provided for @aboutGithubValue.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get aboutGithubValue;

  /// No description provided for @aboutDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Project description'**
  String get aboutDescriptionLabel;

  /// No description provided for @aboutDescriptionValue.
  ///
  /// In en, this message translates to:
  /// **'Study Planner is a Flutter application designed to help students efficiently manage their study schedules and academic tasks. The app works completely offline, allowing users to create and track tasks, organize and search their activities, and view schedules by day or week. It also provides study progress tracking and supports English–Vietnamese language switching. Data is stored locally on the device using shared_preferences combined with JSON serialization, while Provider is used for state management to ensure a simple, lightweight, and maintainable architecture.'**
  String get aboutDescriptionValue;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
