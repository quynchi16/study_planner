import 'package:flutter/material.dart';

class AddEditTaskScreen extends StatelessWidget {
  const AddEditTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Task')),
      body: const SafeArea(
        child: Center(
          child: Icon(Icons.edit_note_outlined, size: 48),
        ),
      ),
    );
  }
}
