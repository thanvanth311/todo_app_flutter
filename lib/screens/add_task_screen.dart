import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list/models/task_data.dart';

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String? newTaskTitle;

    return Container(
      padding: const EdgeInsets.all(30.0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            "Add Task",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.teal, fontSize: 30.0),
          ),
          const SizedBox(height: 20.0),
          TextField(
            onChanged: (newTask) {
              newTaskTitle = newTask;
            },
            autofocus: true,
            textAlign: TextAlign.center,
            decoration: const InputDecoration(
              hintText: "Enter Task",
            ),
          ),
          const SizedBox(height: 15.0),
          TextButton(
            onPressed: () {
              if (newTaskTitle != null && newTaskTitle!.isNotEmpty) {
                Provider.of<TaskData>(context, listen: false).addTask(newTaskTitle!);
              }
              Navigator.pop(context);
            },
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(Colors.teal),
              foregroundColor: WidgetStateProperty.all(Colors.white),
            ),
            child: const Text(
              'Add',
              style: TextStyle(fontSize: 20.0),
            ),
          )
        ],
      ),
    );
  }
}
