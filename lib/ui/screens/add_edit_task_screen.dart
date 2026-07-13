import 'package:flutter/material.dart';
import 'package:study_planner/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:study_planner/models/task.dart';
import 'package:study_planner/provider/task_provider.dart';
import 'package:study_planner/ui/theme/colors.dart';

class AddEditTaskScreen extends StatefulWidget {
  const AddEditTaskScreen({super.key, this.initialTask});

  final Task? initialTask;

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();

  late DateTime _selectedDate;
  late TimeOfDay _startTime;
  late int _durationMinutes;
  late int _priority;

  bool get _isEditMode => widget.initialTask != null;

  @override
  void initState() {
    super.initState();
    final Task? task = widget.initialTask;
    _titleController.text = task?.title ?? '';
    _noteController.text = task?.note ?? '';
    _subjectController.text = task?.subject ?? '';
    _selectedDate = task?.date ?? DateTime.now();
    _startTime = task?.startTime ?? TimeOfDay.now();
    _durationMinutes = task?.durationMinutes ?? 60;
    _priority = task?.priority ?? 2;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    _subjectController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (date != null) {
      setState(() => _selectedDate = date);
    }
  }

  Future<void> _pickTime() async {
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: _startTime,
    );
    if (time != null) {
      setState(() => _startTime = time);
    }
  }

  void _saveTask() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final TaskProvider taskProvider = context.read<TaskProvider>();
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    final DateTime now = DateTime.now();
    final String? normalizedNote = _noteController.text.trim().isEmpty
        ? null
        : _noteController.text.trim();
    final String? normalizedSubject = _subjectController.text.trim().isEmpty
        ? null
        : _subjectController.text.trim();
    final Task? overlappingTask = taskProvider.findOverlappingTask(
      date: _selectedDate,
      startTime: _startTime,
      durationMinutes: _durationMinutes,
      excludeTaskId: widget.initialTask?.id,
    );

    if (overlappingTask != null) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.taskTimeConflictError)));
      return;
    }

    if (_isEditMode) {
      final Task updatedTask = widget.initialTask!.copyWith(
        title: _titleController.text.trim(),
        note: normalizedNote,
        subject: normalizedSubject,
        date: _selectedDate,
        startTime: _startTime,
        durationMinutes: _durationMinutes,
        priority: _priority,
        updatedAt: now,
      );
      taskProvider.updateTask(updatedTask);
    } else {
      final Task newTask = Task(
        id: now.microsecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        note: normalizedNote,
        subject: normalizedSubject,
        date: _selectedDate,
        startTime: _startTime,
        durationMinutes: _durationMinutes,
        priority: _priority,
        isDone: false,
        tags: const <String>[],
        createdAt: now,
        updatedAt: now,
      );
      taskProvider.addTask(newTask);
    }

    Navigator.of(context).pop();
  }

  Future<void> _deleteTask() async {
    if (!_isEditMode) {
      return;
    }

    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final TaskProvider taskProvider = context.read<TaskProvider>();
    final NavigatorState navigator = Navigator.of(context);
    final bool shouldDelete =
        await showDialog<bool>(
          context: context,
          builder: (BuildContext dialogContext) {
            return AlertDialog(
              title: Text(l10n.taskDeleteConfirmTitle),
              content: Text(l10n.taskDeleteConfirmContent),
              actions: <Widget>[
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: Text(l10n.commonCancel),
                ),
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  child: Text(l10n.commonDelete),
                ),
              ],
            );
          },
        ) ??
        false;

    if (!shouldDelete) {
      return;
    }

    taskProvider.deleteTask(widget.initialTask!.id);
    navigator.pop();
  }

  String _priorityLabel(AppLocalizations l10n, int priority) {
    switch (priority) {
      case 1:
        return l10n.taskPriorityLow;
      case 3:
        return l10n.taskPriorityHigh;
      default:
        return l10n.taskPriorityMedium;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final MaterialLocalizations materialLocalizations =
        MaterialLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditMode ? l10n.taskEditTitle : l10n.taskAddTitle),
        actions: _isEditMode
            ? <Widget>[
                IconButton(
                  onPressed: _deleteTask,
                  icon: const Icon(Icons.delete_outline),
                ),
              ]
            : null,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: <Widget>[
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(labelText: l10n.taskFieldTitle),
                textInputAction: TextInputAction.next,
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return l10n.taskTitleRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _subjectController,
                decoration: InputDecoration(labelText: l10n.taskFieldSubject),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _noteController,
                decoration: InputDecoration(labelText: l10n.taskFieldNote),
                minLines: 2,
                maxLines: 4,
              ),
              const SizedBox(height: 16),
              Row(
                children: <Widget>[
                  Expanded(
                    child: _FieldTile(
                      label: l10n.taskFieldDate,
                      value: materialLocalizations.formatMediumDate(
                        _selectedDate,
                      ),
                      icon: Icons.calendar_today_rounded,
                      onTap: _pickDate,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _FieldTile(
                      label: l10n.taskFieldStartTime,
                      value: materialLocalizations.formatTimeOfDay(_startTime),
                      icon: Icons.access_time_rounded,
                      onTap: _pickTime,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(left: 4, bottom: 6),
                          child: Text(
                            l10n.taskFieldDuration,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                        DropdownButtonFormField<int>(
                          initialValue: _durationMinutes,
                          items: <int>[15, 30, 45, 60, 90, 120, 150, 180]
                              .map(
                                (int v) => DropdownMenuItem<int>(
                                  value: v,
                                  child: Text('$v ${l10n.statsMinuteShort}'),
                                ),
                              )
                              .toList(),
                          onChanged: (int? value) {
                            if (value != null) {
                              setState(() => _durationMinutes = value);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(left: 4, bottom: 6),
                          child: Text(
                            l10n.taskFieldPriority,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                        DropdownButtonFormField<int>(
                          initialValue: _priority,
                          items: <int>[1, 2, 3]
                              .map(
                                (int v) => DropdownMenuItem<int>(
                                  value: v,
                                  child: Text(_priorityLabel(l10n, v)),
                                ),
                              )
                              .toList(),
                          onChanged: (int? value) {
                            if (value != null) {
                              setState(() => _priority = value);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _saveTask,
                child: Text(_isEditMode ? l10n.commonUpdate : l10n.commonSave),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldTile extends StatelessWidget {
  const _FieldTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: <Widget>[
            Icon(icon, size: 20, color: AppColors.primaryStrong),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(label, style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
