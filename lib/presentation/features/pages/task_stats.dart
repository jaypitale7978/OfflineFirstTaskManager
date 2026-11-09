import 'package:flutter/material.dart';

class TaskStats extends StatefulWidget {
  const TaskStats({super.key});

  @override
  State<TaskStats> createState() => _TaskStatsState();
}

class _TaskStatsState extends State<TaskStats> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("data"),
      ),
    );
  }
}
