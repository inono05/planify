import 'package:flutter/material.dart';
import 'package:planify/src/core/forms/app_form.dart';

class TaskCreatedModal extends StatelessWidget {
  const TaskCreatedModal({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create Task'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [AppField(onChanged: (value) {}, field: "Task name")],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('OK'),
        ),
      ],
    );
  }
}

Future<void> taskCreatedModal(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) => const TaskCreatedModal(),
  );
}
