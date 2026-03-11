import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:study_planner/models/task.dart';
import 'package:study_planner/provider/task_provider.dart';

class AddEditTaskScreen extends StatefulWidget {
  const AddEditTaskScreen({super.key});

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _saveTask(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final TaskProvider taskProvider = context.read<TaskProvider>();
    final DateTime now = DateTime.now();

    final Task newTask = Task(
      id: now.microsecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      note: null,
      date: taskProvider.selectedDate,
      startTime: TimeOfDay.now(),
      durationMinutes: 60,
      priority: 2,
      isDone: false,
      subject: null,
      tags: const <String>[],
      createdAt: now,
      updatedAt: now,
    );

    taskProvider.addTask(newTask);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Task')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                  textInputAction: TextInputAction.done,
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Title is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => _saveTask(context),
                  child: const Text('Save'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
