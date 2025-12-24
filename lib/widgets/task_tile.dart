import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {

  final bool isChecked;
  final String taskTitle;
  final void Function(bool?) checkBoxCallBack;
  final void Function()? longPressCallBack;

  const TaskTile({super.key,required this.isChecked, required this.taskTitle, required this.checkBoxCallBack, required this.longPressCallBack});
  @override
  Widget build(BuildContext context) {
    return ListTile(title: Text(taskTitle, style: TextStyle(decoration: isChecked ? TextDecoration.lineThrough : null, fontWeight: FontWeight.w500),),
        onLongPress: longPressCallBack,
        trailing:Checkbox(
          value: isChecked,
          onChanged: checkBoxCallBack,
          activeColor: Colors.teal,
        ));

  }
}
// TaskCheckBox(checkBoxState : isChecked , toggleCheckBox:
