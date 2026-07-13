import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:study_planner/models/task.dart';

class TaskSerializer {
  static String encode(List<Task> tasks) {
    final List<Map<String, dynamic>> jsonList = tasks
        .map((Task task) => _taskToMap(task))
        .toList();
    return jsonEncode(jsonList);
  }

  static List<Task> decode(String? rawJson) {
    if (rawJson == null || rawJson.isEmpty) {
      return <Task>[];
    }

    try {
      final dynamic decoded = jsonDecode(rawJson);
      if (decoded is! List<dynamic>) {
        return <Task>[];
      }

      return decoded
          .whereType<Map<String, dynamic>>()
          .map((Map<String, dynamic> item) => _mapToTask(item))
          .toList();
    } catch (_) {
      return <Task>[];
    }
  }

  static Map<String, dynamic> _taskToMap(Task task) {
    return <String, dynamic>{
      'id': task.id,
      'title': task.title,
      'note': task.note,
      'date': task.date.toIso8601String(),
      'startTimeHour': task.startTime.hour,
      'startTimeMinute': task.startTime.minute,
      'durationMinutes': task.durationMinutes,
      'priority': task.priority,
      'isDone': task.isDone,
      'subject': task.subject,
      'tags': task.tags,
      'createdAt': task.createdAt.toIso8601String(),
      'updatedAt': task.updatedAt.toIso8601String(),
    };
  }

  static Task _mapToTask(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as String? ?? '',
      title: map['title'] as String? ?? '',
      note: map['note'] as String?,
      date: _parseDate(map['date']),
      startTime: TimeOfDay(
        hour: map['startTimeHour'] as int? ?? 0,
        minute: map['startTimeMinute'] as int? ?? 0,
      ),
      durationMinutes: map['durationMinutes'] as int? ?? 60,
      priority: map['priority'] as int? ?? 2,
      isDone: map['isDone'] as bool? ?? false,
      subject: map['subject'] as String?,
      tags: _parseTags(map['tags']),
      createdAt: _parseDate(map['createdAt']),
      updatedAt: _parseDate(map['updatedAt']),
    );
  }

  static DateTime _parseDate(dynamic raw) {
    if (raw is String) {
      return DateTime.tryParse(raw) ?? DateTime.now();
    }
    return DateTime.now();
  }

  static List<String> _parseTags(dynamic raw) {
    if (raw is List<dynamic>) {
      return raw.map((dynamic item) => item.toString()).toList();
    }
    return <String>[];
  }
}
