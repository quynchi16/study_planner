import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:study_planner/l10n/app_localizations.dart';
import 'package:study_planner/models/task.dart';
import 'package:study_planner/provider/task_provider.dart';
import 'package:study_planner/ui/theme/colors.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final MaterialLocalizations materialLocalizations =
        MaterialLocalizations.of(context);
    final List<Task> tasks = context.watch<TaskProvider>().tasks;
    final DateTime today = _normalizedDate(DateTime.now());
    final DateTime weekStart = today.subtract(
      Duration(days: today.weekday - DateTime.monday),
    );
    final DateTime weekEnd = weekStart.add(const Duration(days: 6));

    final List<Task> todayTasks = tasks
        .where((Task task) => _isSameDate(task.date, today))
        .toList();
    final List<Task> weekTasks = tasks.where((Task task) {
      final DateTime taskDate = _normalizedDate(task.date);
      return !taskDate.isBefore(weekStart) && !taskDate.isAfter(weekEnd);
    }).toList();

    final int doneToday = todayTasks.where((Task task) => task.isDone).length;
    final int pendingToday = todayTasks.length - doneToday;
    final int doneWeek = weekTasks.where((Task task) => task.isDone).length;
    final int pendingWeek = weekTasks.length - doneWeek;
    final int todayMinutes = todayTasks.fold<int>(
      0,
      (int sum, Task task) => sum + task.durationMinutes,
    );
    final int weekMinutes = weekTasks.fold<int>(
      0,
      (int sum, Task task) => sum + task.durationMinutes,
    );
    final List<MapEntry<String, int>> topSubjects = _topSubjects(weekTasks);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          children: <Widget>[
            Text(
              l10n.statsTitle,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              materialLocalizations.formatMediumDate(today),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            _StatsCard(
              title: l10n.statsToday,
              doneCount: doneToday,
              pendingCount: pendingToday,
              durationMinutes: todayMinutes,
              completionValue: todayTasks.isEmpty
                  ? 0
                  : doneToday / todayTasks.length,
            ),
            const SizedBox(height: 10),
            _StatsCard(
              title: l10n.statsThisWeek,
              doneCount: doneWeek,
              pendingCount: pendingWeek,
              durationMinutes: weekMinutes,
              completionValue: weekTasks.isEmpty
                  ? 0
                  : doneWeek / weekTasks.length,
            ),
            const SizedBox(height: 16),
            Text(
              l10n.statsTopSubjects,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            if (topSubjects.isEmpty)
              Text(l10n.statsNoSubjectData)
            else
              ...topSubjects.map(
                (MapEntry<String, int> entry) => Card(
                  child: ListTile(
                    title: Text(entry.key),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primarySoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text('${entry.value} ${l10n.statsMinuteShort}'),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  DateTime _normalizedDate(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  bool _isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  List<MapEntry<String, int>> _topSubjects(List<Task> tasks) {
    final Map<String, int> durationBySubject = <String, int>{};
    for (final Task task in tasks) {
      final String subject = (task.subject ?? '').trim();
      if (subject.isEmpty) {
        continue;
      }

      durationBySubject.update(
        subject,
        (int value) => value + task.durationMinutes,
        ifAbsent: () => task.durationMinutes,
      );
    }

    final List<MapEntry<String, int>> sortedEntries =
        durationBySubject.entries.toList()
          ..sort((MapEntry<String, int> a, MapEntry<String, int> b) {
            return b.value.compareTo(a.value);
          });
    return sortedEntries.take(3).toList();
  }
}

class _StatsCard extends StatelessWidget {
  const _StatsCard({
    required this.title,
    required this.doneCount,
    required this.pendingCount,
    required this.durationMinutes,
    required this.completionValue,
  });

  final String title;
  final int doneCount;
  final int pendingCount;
  final int durationMinutes;
  final double completionValue;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[AppColors.primarySoft, AppColors.surface],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Expanded(
                  child: SizedBox(
                    height: 102,
                    child: _StatItem(
                      label: l10n.statsDone,
                      value: '$doneCount',
                      color: AppColors.accentMint,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SizedBox(
                    height: 102,
                    child: _StatItem(
                      label: l10n.statsPending,
                      value: '$pendingCount',
                      color: AppColors.accentPeach,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SizedBox(
                    height: 102,
                    child: _StatItem(
                      label: l10n.statsStudyTime,
                      value: '$durationMinutes',
                      color: AppColors.accentSky,
                      suffix: l10n.statsMinuteShort,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: LinearProgressIndicator(
                minHeight: 6,
                value: completionValue,
                backgroundColor: AppColors.surfaceSoft,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.primaryStrong,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${(completionValue * 100).round()}%',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryStrong,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.label,
    required this.value,
    required this.color,
    this.suffix,
  });

  final String label;
  final String value;
  final Color color;
  final String? suffix;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          SizedBox(
            height: 20,
            child: suffix == null
                ? const SizedBox.shrink()
                : Center(
                    child: Text(
                      suffix!,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
