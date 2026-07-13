import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:study_planner/models/task.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  static const String _channelId = 'study_tasks';
  static const String _channelName = 'Study task reminders';
  static const String _channelDescription =
      'Notifications when a scheduled study task starts.';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) {
      return;
    }

    await _configureLocalTimeZone();

    const InitializationSettings settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
      macOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
      linux: LinuxInitializationSettings(
        defaultActionName: 'Open notification',
      ),
      windows: WindowsInitializationSettings(
        appName: 'Study Planner',
        appUserModelId: 'com.example.study_planner',
        guid: 'e6b2b72e-4a8c-4c0d-9e5d-1d4c1b3f9a01',
      ),
    );

    await _plugin.initialize(settings: settings);
    await _configurePermissions();
    _initialized = true;
  }

  Future<void> scheduleTaskNotification(Task task) async {
    if (!_initialized || !_supportsScheduledNotifications) {
      return;
    }

    if (!_shouldSchedule(task)) {
      await cancelTaskNotification(task.id);
      return;
    }

    final DateTime scheduledAt = _scheduledAt(task);
    final NotificationDetails notificationDetails = NotificationDetails(
      android: const AndroidNotificationDetails(
        _channelId,
        _channelName,
        channelDescription: _channelDescription,
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
        enableVibration: true,
        category: AndroidNotificationCategory.reminder,
        styleInformation: BigTextStyleInformation(''),
      ),
      iOS: const DarwinNotificationDetails(),
      macOS: const DarwinNotificationDetails(),
    );

    await _plugin.zonedSchedule(
      id: _notificationId(task.id),
      title: 'Study Planner',
      body: _notificationBody(task),
      scheduledDate: tz.TZDateTime.from(scheduledAt, tz.local),
      notificationDetails: notificationDetails,
      payload: task.id,
      androidScheduleMode: await _androidScheduleMode(),
    );
  }

  Future<void> cancelTaskNotification(String taskId) async {
    if (!_initialized) {
      return;
    }

    await _plugin.cancel(id: _notificationId(taskId));
  }

  Future<void> rescheduleAllTasks(Iterable<Task> tasks) async {
    if (!_initialized || !_supportsScheduledNotifications) {
      return;
    }

    await _plugin.cancelAll();
    for (final Task task in tasks) {
      await scheduleTaskNotification(task);
    }
  }

  Future<void> cancelAllTaskNotifications() async {
    if (!_initialized) {
      return;
    }

    await _plugin.cancelAll();
  }

  bool get _supportsScheduledNotifications {
    if (kIsWeb) {
      return false;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return true;
      case TargetPlatform.fuchsia:
      case TargetPlatform.linux:
      case TargetPlatform.windows:
        return false;
    }
  }

  Future<void> _configurePermissions() async {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        final AndroidFlutterLocalNotificationsPlugin? android = _plugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();
        await android?.createNotificationChannel(
          const AndroidNotificationChannel(
            _channelId,
            _channelName,
            description: _channelDescription,
            importance: Importance.max,
          ),
        );
        await android?.requestNotificationsPermission();
        final bool canScheduleExact =
            await android?.canScheduleExactNotifications() ?? false;
        if (!canScheduleExact) {
          await android?.requestExactAlarmsPermission();
        }
        break;
      case TargetPlatform.iOS:
        await _plugin
            .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin
            >()
            ?.requestPermissions(alert: true, badge: true, sound: true);
        break;
      case TargetPlatform.macOS:
        await _plugin
            .resolvePlatformSpecificImplementation<
              MacOSFlutterLocalNotificationsPlugin
            >()
            ?.requestPermissions(alert: true, badge: true, sound: true);
        break;
      case TargetPlatform.fuchsia:
      case TargetPlatform.linux:
      case TargetPlatform.windows:
        break;
    }
  }

  Future<void> _configureLocalTimeZone() async {
    tz.initializeTimeZones();

    if (kIsWeb ||
        defaultTargetPlatform == TargetPlatform.linux ||
        defaultTargetPlatform == TargetPlatform.windows) {
      return;
    }

    final TimezoneInfo timeZoneInfo = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timeZoneInfo.identifier));
  }

  Future<AndroidScheduleMode> _androidScheduleMode() async {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return AndroidScheduleMode.exactAllowWhileIdle;
    }

    final AndroidFlutterLocalNotificationsPlugin? android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final bool canScheduleExact =
        await android?.canScheduleExactNotifications() ?? false;
    return canScheduleExact
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;
  }

  bool _shouldSchedule(Task task) {
    if (task.isDone) {
      return false;
    }

    return _scheduledAt(task).isAfter(DateTime.now());
  }

  DateTime _scheduledAt(Task task) {
    final start = DateTime(
      task.date.year,
      task.date.month,
      task.date.day,
      task.startTime.hour,
      task.startTime.minute,
    );

    return start.subtract(const Duration(minutes: 30));
  }

  String _notificationBody(Task task) {
    final String subject = (task.subject ?? '').trim();
    final String note = (task.note ?? '').trim();

    final String time =
        '${task.startTime.hour.toString().padLeft(2, '0')}:'
        '${task.startTime.minute.toString().padLeft(2, '0')}';

    final StringBuffer body = StringBuffer();

    body.writeln(' Công việc: ${task.title}');
    body.writeln(' Bắt đầu lúc: $time');
    body.writeln(' Nhắc trước 30 phút');

    if (subject.isNotEmpty) {
      body.writeln('Môn học: $subject');
    }

    if (note.isNotEmpty) {
      body.writeln('Ghi chú: $note');
    }

    return body.toString().trim();
  }

  int _notificationId(String taskId) {
    final int? parsed = int.tryParse(taskId);
    if (parsed != null) {
      return parsed & 0x7fffffff;
    }

    return taskId.codeUnits.fold<int>(
      0,
      (int value, int codeUnit) => ((value * 31) + codeUnit) & 0x7fffffff,
    );
  }
}
