import 'package:flutter/material.dart';

class TaskSetting extends StatefulWidget {
  const TaskSetting({super.key});

  @override
  State<TaskSetting> createState() => _TaskSettingState();
}

class _TaskSettingState extends State<TaskSetting> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("data"),
      ),
    );
  }
}
