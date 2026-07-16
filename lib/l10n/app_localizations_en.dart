// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonAppTitle => 'Study Planner';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonSave => 'Save';

  @override
  String get commonUpdate => 'Update';

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonEnglish => 'English';

  @override
  String get commonVietnamese => 'Vietnamese';

  @override
  String get taskAddTitle => 'Add Task';

  @override
  String get taskEditTitle => 'Edit Task';

  @override
  String get taskFieldTitle => 'Title';

  @override
  String get taskFieldNote => 'Description';

  @override
  String get taskFieldSubject => 'Subject';

  @override
  String get taskFieldDate => 'Date';

  @override
  String get taskFieldStartTime => 'Start time';

  @override
  String get taskFieldDuration => 'Duration (minutes)';

  @override
  String get taskFieldPriority => 'Priority';

  @override
  String get taskPriorityLow => 'Low';

  @override
  String get taskPriorityMedium => 'Medium';

  @override
  String get taskPriorityHigh => 'High';

  @override
  String get taskTitleRequired => 'Title is required';

  @override
  String get taskTimeConflictError =>
      'This time overlaps with another task. Please choose a different time.';

  @override
  String get taskDeleteConfirmTitle => 'Delete task?';

  @override
  String get taskDeleteConfirmContent => 'This action cannot be undone.';

  @override
  String get homeSearchHint => 'Search by title, note, subject or tags';

  @override
  String get homeSortByLabel => 'Sort by';

  @override
  String get homeSortByTime => 'Time';

  @override
  String get homeSortByPriority => 'Priority';

  @override
  String get homeSortByCreatedAt => 'Created date';

  @override
  String get homeTodayClassTitle => 'Today\'s Class';

  @override
  String get homeUpcomingTitle => 'Coming up next';

  @override
  String get homeTimelineTitle => 'Timeline';

  @override
  String get homeNoClassToday => 'No class scheduled for this date';

  @override
  String get homeNoTasks => 'No tasks found';

  @override
  String get notificationTitle => 'Study Planner';

  @override
  String notificationTask(Object task) {
    return 'Task: $task';
  }

  @override
  String notificationStartTime(Object time) {
    return 'Starts at: $time';
  }

  @override
  String get notificationReminder => 'Starts in 30 minutes';

  @override
  String notificationSubject(Object subject) {
    return 'Subject: $subject';
  }

  @override
  String notificationNote(Object note) {
    return 'Note: $note';
  }

  @override
  String get statsTitle => 'Statistics';

  @override
  String get statsToday => 'Today';

  @override
  String get statsThisWeek => 'This week';

  @override
  String get statsDone => 'Done';

  @override
  String get statsPending => 'Pending';

  @override
  String get statsStudyTime => 'Study time';

  @override
  String get statsTopSubjects => 'Top subjects (this week)';

  @override
  String get statsNoSubjectData => 'No subject data yet';

  @override
  String get statsMinuteShort => 'min';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguageLabel => 'App language';

  @override
  String get settingsOpenAbout => 'About';

  @override
  String get settingsResetData => 'Reset all data';

  @override
  String get settingsResetConfirmTitle => 'Reset all data?';

  @override
  String get settingsResetConfirmContent =>
      'This will delete all saved tasks on this device.';

  @override
  String get settingsResetSuccess => 'All data has been reset.';

  @override
  String get aboutTitle => 'About';

  @override
  String get aboutGroupLabel => 'Group';

  @override
  String get aboutGroupValue => 'Group 4';

  @override
  String get aboutMembersLabel => 'Members';

  @override
  String get aboutMembersValue =>
      'Do Quynh Chi - 23010618\nDo Van Khanh - 23013929\nBui Van Khoa - 23012842';

  @override
  String get aboutVersionLabel => 'Version';

  @override
  String get aboutVersionValue => '1.0.0';

  @override
  String get aboutGithubLabel => 'GitHub';

  @override
  String get aboutGithubValue => 'https://github.com/quynchi16/LTTBDD_nhom4_study_planner';

  @override
  String get aboutDescriptionLabel => 'Project description';

  @override
  String get aboutDescriptionValue =>
      'Study Planner is a Flutter application designed to help students efficiently manage their study schedules and academic tasks. The app works completely offline, allowing users to create and track tasks, organize and search their activities, and view schedules by day or week. It also provides study progress tracking and supports English–Vietnamese language switching. Data is stored locally on the device using shared_preferences combined with JSON serialization, while Provider is used for state management to ensure a simple, lightweight, and maintainable architecture.';
}
