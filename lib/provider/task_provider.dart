import 'dart:async';

import 'package:flutter/material.dart';
import 'package:study_planner/models/task.dart';
import 'package:study_planner/services/local_storage_service.dart';
import 'package:study_planner/services/notification_service.dart';
import 'package:study_planner/services/task_serializer.dart';

enum TaskSortBy { time, priority, createdAt }

class TaskProvider extends ChangeNotifier {
  TaskProvider({
    LocalStorageService? localStorageService,
    NotificationService? notificationService,
  }) : _localStorageService = localStorageService ?? LocalStorageService(),
       _notificationService =
           notificationService ?? NotificationService.instance {
    load();
  }

  static const String _tasksJsonKey = 'tasks_json';

  final LocalStorageService _localStorageService;
  final NotificationService _notificationService;
  DateTime _selectedDate = DateTime.now();
  final List<Task> _tasks = <Task>[];
  String _searchQuery = '';
  TaskSortBy _sortBy = TaskSortBy.time;

  DateTime get selectedDate => _selectedDate;

  List<Task> get tasks => List<Task>.unmodifiable(_tasks);
  String get searchQuery => _searchQuery;
  TaskSortBy get sortBy => _sortBy;

  void setSelectedDate(DateTime value) {
    _selectedDate = DateTime(value.year, value.month, value.day);
    notifyListeners();
  }

  Task? findOverlappingTask({
    required DateTime date,
    required TimeOfDay startTime,
    required int durationMinutes,
    String? excludeTaskId,
  }) {
    final DateTime newStart = DateTime(
      date.year,
      date.month,
      date.day,
      startTime.hour,
      startTime.minute,
    );
    final DateTime newEnd = newStart.add(Duration(minutes: durationMinutes));

    for (final Task task in _tasks) {
      if (task.id == excludeTaskId) {
        continue;
      }

      final DateTime existingStart = DateTime(
        task.date.year,
        task.date.month,
        task.date.day,
        task.startTime.hour,
        task.startTime.minute,
      );
      final DateTime existingEnd = existingStart.add(
        Duration(minutes: task.durationMinutes),
      );

      if (newStart.isBefore(existingEnd) && newEnd.isAfter(existingStart)) {
        return task;
      }
    }

    return null;
  }

  List<Task> tasksByDate(DateTime date) {
    return _tasks.where((task) => _isSameDate(task.date, date)).toList();
  }

  List<Task> visibleTasksByDate(DateTime date) {
    final List<Task> visibleTasks = tasksByDate(
      date,
    ).where(_matchesSearchQuery).toList();
    _sortTasks(visibleTasks);
    return visibleTasks;
  }

  void setSearchQuery(String value) {
    final String normalizedQuery = value.trim();
    if (_searchQuery == normalizedQuery) {
      return;
    }

    _searchQuery = normalizedQuery;
    notifyListeners();
  }

  void setSortBy(TaskSortBy value) {
    if (_sortBy == value) {
      return;
    }

    _sortBy = value;
    notifyListeners();
  }

  Future<void> load() async {
    final String? rawJson = await _localStorageService.getString(_tasksJsonKey);
    final List<Task> loadedTasks = TaskSerializer.decode(rawJson);
    _tasks
      ..clear()
      ..addAll(loadedTasks);
    unawaited(_notificationService.rescheduleAllTasks(_tasks));
    notifyListeners();
  }

  Future<void> save() async {
    final String rawJson = TaskSerializer.encode(_tasks);
    await _localStorageService.setString(_tasksJsonKey, rawJson);
  }

  Future<void> resetAllData() async {
    _tasks.clear();
    _selectedDate = DateTime.now();
    _searchQuery = '';
    _sortBy = TaskSortBy.time;
    notifyListeners();
    await _notificationService.cancelAllTaskNotifications();
    await _localStorageService.remove(_tasksJsonKey);
  }

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
    unawaited(_notificationService.scheduleTaskNotification(task));
    unawaited(save());
  }

  void updateTask(Task task) {
    final int index = _tasks.indexWhere(
      (currentTask) => currentTask.id == task.id,
    );
    if (index == -1) {
      return;
    }

    _tasks[index] = task.copyWith(updatedAt: DateTime.now());
    final Task updatedTask = _tasks[index];
    notifyListeners();
    unawaited(_notificationService.scheduleTaskNotification(updatedTask));
    unawaited(save());
  }

  void deleteTask(String taskId) {
    _tasks.removeWhere((task) => task.id == taskId);
    notifyListeners();
    unawaited(_notificationService.cancelTaskNotification(taskId));
    unawaited(save());
  }

  void toggleDone(String taskId) {
    final int index = _tasks.indexWhere((task) => task.id == taskId);
    if (index == -1) {
      return;
    }

    final Task task = _tasks[index];
    _tasks[index] = task.copyWith(
      isDone: !task.isDone,
      updatedAt: DateTime.now(),
    );
    final Task updatedTask = _tasks[index];
    notifyListeners();
    unawaited(_notificationService.scheduleTaskNotification(updatedTask));
    unawaited(save());
  }

  bool _isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool _matchesSearchQuery(Task task) {
    if (_searchQuery.isEmpty) {
      return true;
    }

    final String query = _searchQuery.toLowerCase();
    final String title = task.title.toLowerCase();
    final String note = (task.note ?? '').toLowerCase();
    final String subject = (task.subject ?? '').toLowerCase();
    final String tags = task.tags.join(' ').toLowerCase();

    return title.contains(query) ||
        note.contains(query) ||
        subject.contains(query) ||
        tags.contains(query);
  }

  void _sortTasks(List<Task> tasks) {
    switch (_sortBy) {
      case TaskSortBy.time:
        tasks.sort((Task a, Task b) {
          final int aMinuteOfDay = a.startTime.hour * 60 + a.startTime.minute;
          final int bMinuteOfDay = b.startTime.hour * 60 + b.startTime.minute;
          return aMinuteOfDay.compareTo(bMinuteOfDay);
        });
      case TaskSortBy.priority:
        tasks.sort((Task a, Task b) => b.priority.compareTo(a.priority));
      case TaskSortBy.createdAt:
        tasks.sort((Task a, Task b) => b.createdAt.compareTo(a.createdAt));
    }
  }
}
