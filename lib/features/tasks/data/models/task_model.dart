
import 'dart:convert';

import 'package:untitled1/features/tasks/domain/entities/task.dart';

class TaskModel {
  String? message;
  List<TaskModelResponse>? tasks;

  TaskModel({this.message, this.tasks});

  factory TaskModel.fromJson(String str) =>
      TaskModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory TaskModel.fromMap(Map<String, dynamic> json) => TaskModel(
    message: json["message"],
    tasks: json["tasks"] == null
        ? []
        : List<TaskModelResponse>.from(
      json["tasks"].map(
            (x) => TaskModelResponse.fromMap(x),
      ),
    ),
  );

  Map<String, dynamic> toMap() => {
    "message": message,
    "tasks": tasks == null
        ? []
        : List<dynamic>.from(
      tasks!.map((x) => x.toMap()),
    ),
  };

  List<Task> toEntityList() {
    return (tasks ?? []).map((e) => e.toEntity()).toList();
  }
}

class TaskModelResponse {
  int? id;
  String? title;
  bool? isCompleted;
  DateTime dueDate;
  DateTime? completedAt;

  TaskModelResponse({
    this.id,
    this.title,
    this.isCompleted,
    required this.dueDate,
    this.completedAt,
  });

  factory TaskModelResponse.fromJson(String str) =>
      TaskModelResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory TaskModelResponse.fromMap(Map<String, dynamic> json) =>
      TaskModelResponse(
        id: json["id"],
        title: json["title"],
        isCompleted: json["is_completed"],
        dueDate: json["due_date"] != null
            ? DateTime.parse(json["due_date"])
            : DateTime.now(),
        completedAt: json["completed_at"] != null
            ? DateTime.parse(json["completed_at"])
            : null,
      );

  Map<String, dynamic> toMap() => {
    "id": id,
    "title": title,
    "is_completed": isCompleted,
    "due_date": dueDate.toUtc().toIso8601String(),
    "completed_at": completedAt?.toUtc().toIso8601String(),
  };

  // Model to Entity mapping
  Task toEntity() {
    return Task(
      id: id ?? 0,
      title: title ?? '',
      isCompleted: isCompleted ?? false,
      dueDate: dueDate,
      completedAt: completedAt,
    );
  }
}
