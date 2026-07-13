import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:study_planner/l10n/app_localizations.dart';
import 'package:study_planner/models/task.dart';
import 'package:study_planner/provider/task_provider.dart';
import 'package:study_planner/ui/screens/add_edit_task_screen.dart';
import 'package:study_planner/ui/theme/colors.dart';
import 'package:study_planner/ui/widgets/task_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final String providerQuery = context.read<TaskProvider>().searchQuery;
    if (_searchController.text == providerQuery) {
      return;
    }

    _searchController.value = TextEditingValue(
      text: providerQuery,
      selection: TextSelection.collapsed(offset: providerQuery.length),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _sortLabel(AppLocalizations l10n, TaskSortBy sortBy) {
    switch (sortBy) {
      case TaskSortBy.time:
        return l10n.homeSortByTime;
      case TaskSortBy.priority:
        return l10n.homeSortByPriority;
      case TaskSortBy.createdAt:
        return l10n.homeSortByCreatedAt;
    }
  }

  Task? _featuredTask(List<Task> tasks) {
    if (tasks.isEmpty) {
      return null;
    }

    final TimeOfDay now = TimeOfDay.now();
    final int nowMinutes = now.hour * 60 + now.minute;

    // Filter incomplete tasks whose start time hasn't passed yet,
    // or that are still in progress (start + duration > now).
    final List<Task> upcoming = tasks.where((Task task) {
      if (task.isDone) return false;
      final int startMin = task.startTime.hour * 60 + task.startTime.minute;
      final int endMin = startMin + task.durationMinutes;
      return endMin > nowMinutes;
    }).toList();

    if (upcoming.isEmpty) {
      // All done or past – just show the last one of the day.
      final List<Task> sorted = List<Task>.from(tasks)
        ..sort((Task a, Task b) {
          final int aMin = a.startTime.hour * 60 + a.startTime.minute;
          final int bMin = b.startTime.hour * 60 + b.startTime.minute;
          return bMin.compareTo(aMin);
        });
      return sorted.first;
    }

    // Sort upcoming by start time ascending → nearest first.
    upcoming.sort((Task a, Task b) {
      final int aMin = a.startTime.hour * 60 + a.startTime.minute;
      final int bMin = b.startTime.hour * 60 + b.startTime.minute;
      return aMin.compareTo(bMin);
    });

    return upcoming.first;
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final TaskProvider taskProvider = context.watch<TaskProvider>();
    final MaterialLocalizations materialLocalizations =
        MaterialLocalizations.of(context);
    final List<Task> tasks = taskProvider.visibleTasksByDate(
      taskProvider.selectedDate,
    );
    final Task? featuredTask = _featuredTask(tasks);
    final int doneCount = tasks.where((Task task) => task.isDone).length;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (BuildContext context) => const AddEditTaskScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 100),
          children: <Widget>[
            const SizedBox(height: 4),
            Text(
              l10n.homeTodayClassTitle,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 2),
            Text(
              materialLocalizations.formatFullDate(taskProvider.selectedDate),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            if (featuredTask != null) ...[
              Text(
                l10n.homeUpcomingTitle,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 6),
            ],
            _FeaturedClassCard(
              task: featuredTask,
              doneCount: doneCount,
              totalCount: tasks.length,
              noClassLabel: l10n.homeNoClassToday,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _searchController,
              onChanged: taskProvider.setSearchQuery,
              decoration: InputDecoration(
                hintText: l10n.homeSearchHint,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: const Icon(
                  Icons.tune_rounded,
                  size: 20,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                Text(
                  l10n.homeSortByLabel,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DropdownButtonFormField<TaskSortBy>(
                    initialValue: taskProvider.sortBy,
                    items: TaskSortBy.values
                        .map(
                          (TaskSortBy sortBy) => DropdownMenuItem<TaskSortBy>(
                            value: sortBy,
                            child: Text(_sortLabel(l10n, sortBy)),
                          ),
                        )
                        .toList(),
                    onChanged: (TaskSortBy? value) {
                      if (value == null) {
                        return;
                      }
                      taskProvider.setSortBy(value);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Text(
                  l10n.homeTimelineTitle,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primarySoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${tasks.length}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryStrong,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (tasks.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 26,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Container(
                        height: 56,
                        width: 56,
                        decoration: BoxDecoration(
                          color: AppColors.primarySoft,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(
                          Icons.event_note_outlined,
                          size: 30,
                          color: AppColors.primaryStrong,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        l10n.homeNoTasks,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              )
            else
              ...tasks.map(
                (Task task) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TaskCard(
                    task: task,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) {
                            return AddEditTaskScreen(initialTask: task);
                          },
                        ),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedClassCard extends StatelessWidget {
  const _FeaturedClassCard({
    required this.task,
    required this.doneCount,
    required this.totalCount,
    required this.noClassLabel,
  });

  final Task? task;
  final int doneCount;
  final int totalCount;
  final String noClassLabel;

  @override
  Widget build(BuildContext context) {
    final MaterialLocalizations localizations = MaterialLocalizations.of(
      context,
    );
    final double progressValue = totalCount == 0 ? 0 : doneCount / totalCount;
    final Task? currentTask = task;

    if (currentTask == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: <Widget>[
              Container(
                height: 54,
                width: 54,
                decoration: BoxDecoration(
                  color: AppColors.surfaceSoft,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.school_outlined,
                  color: AppColors.primaryStrong,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  noClassLabel,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final DateTime endDateTime = DateTime(
      2000,
      1,
      1,
      currentTask.startTime.hour,
      currentTask.startTime.minute,
    ).add(Duration(minutes: currentTask.durationMinutes));
    final TimeOfDay endTime = TimeOfDay(
      hour: endDateTime.hour,
      minute: endDateTime.minute,
    );

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.accentMint,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${localizations.formatTimeOfDay(currentTask.startTime)} - ${localizations.formatTimeOfDay(endTime)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              currentTask.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            if ((currentTask.subject ?? '').trim().isNotEmpty) ...<Widget>[
              const SizedBox(height: 4),
              Text(
                currentTask.subject!.trim(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: LinearProgressIndicator(
                minHeight: 8,
                value: progressValue,
                backgroundColor: AppColors.surfaceSoft,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.primaryStrong,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$doneCount/$totalCount',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
