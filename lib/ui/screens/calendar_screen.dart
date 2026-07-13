import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:study_planner/provider/task_provider.dart';
import 'package:study_planner/ui/screens/add_edit_task_screen.dart';
import 'package:study_planner/ui/theme/colors.dart';
import 'package:study_planner/ui/widgets/task_card.dart';
import 'package:study_planner/ui/widgets/week_selector.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TaskProvider taskProvider = context.watch<TaskProvider>();
    final MaterialLocalizations materialLocalizations =
        MaterialLocalizations.of(context);
    final DateTime selectedDate = taskProvider.selectedDate;
    final tasks = taskProvider.tasksByDate(selectedDate);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(6, 14, 6, 10),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: <Widget>[
                          const Icon(
                            Icons.calendar_month_rounded,
                            color: AppColors.primaryStrong,
                            size: 22,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            materialLocalizations.formatMediumDate(
                              selectedDate,
                            ),
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    WeekSelector(
                      selectedDate: selectedDate,
                      onDateSelected: taskProvider.setSelectedDate,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: tasks.isEmpty
                  ? Center(
                      child: Card(
                        margin: const EdgeInsets.symmetric(horizontal: 28),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 24,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Container(
                                height: 48,
                                width: 48,
                                decoration: BoxDecoration(
                                  color: AppColors.primarySoft,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Icon(
                                  Icons.event_available_outlined,
                                  size: 26,
                                  color: AppColors.primaryStrong,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                materialLocalizations.formatMediumDate(
                                  selectedDate,
                                ),
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      itemCount: tasks.length,
                      separatorBuilder: (BuildContext context, int index) =>
                          const SizedBox(height: 10),
                      itemBuilder: (BuildContext context, int index) =>
                          TaskCard(
                            task: tasks[index],
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (BuildContext context) {
                                    return AddEditTaskScreen(
                                      initialTask: tasks[index],
                                    );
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
