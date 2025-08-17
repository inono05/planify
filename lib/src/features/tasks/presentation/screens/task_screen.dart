import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:planify/src/features/tasks/presentation/screens/task_created_modal.dart';

import '../../../../shared/shared.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AppText.h2(title: 'Tasks', fontWeight: FontWeight.w700),
      ),
      body: SingleChildScrollView(),
      bottomSheet: Container(
        color: context.surface,
        child: Padding(
          padding: const EdgeInsets.all(AppSize.p20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppButton(
                title: 'Add Task',
                onPressed: () {
                  taskCreatedModal(context).then((value) {});
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
