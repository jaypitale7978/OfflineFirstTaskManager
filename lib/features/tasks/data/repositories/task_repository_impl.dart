import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:untitled1/core/api_endpoints.dart';
import 'package:untitled1/features/tasks/data/models/task_model.dart';
import 'package:untitled1/features/tasks/domain/entities/task.dart';
import 'package:untitled1/features/tasks/domain/repositories/task_repository.dart';
import 'package:http/http.dart' as http;

class TaskRepositoryImpl implements TaskRepository {
  @override
  Future<List<Task>> getTasks() async {
    final uri = Uri.parse(ApiEndpoints.getAllTasks);
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final result = TaskModel.fromJson(response.body);
      debugPrint(response.body);
      return result.toEntityList();
    } else {
      throw Exception('Failed to fetch tasks');
    }
  }

  @override
  Future<Task> updateTask(int id, String title, bool isCompleted ,DateTime dueDate) async {
    final uri = Uri.parse(ApiEndpoints.putTask(id));
    var body = {
      'title': title,
      'is_completed': isCompleted,
      'due_date': dueDate.toUtc().toIso8601String(),
    };
    final response = await http.put(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      final jsonData = jsonDecode(response.body);
      final taskJson = jsonData['task'];
      final result = TaskModelResponse.fromMap(taskJson);
      return result.toEntity();
    } else {
      throw Exception('Failed to update task: ${response.statusCode}');
    }
  }

  @override
  Future<Task> addTask(String title) async {
    final uri = Uri.parse(ApiEndpoints.addTask);
    var body = {
      'title': title,
      'is_completed': false,
      'due_date': DateTime.now().toUtc().toIso8601String(),
    };
    final result = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    if (result.statusCode == 200 || result.statusCode == 201) {
      final decode = jsonDecode(result.body);
      final taskJson = decode['task'];
      final output = TaskModelResponse.fromMap(taskJson);
      return output.toEntity();
    } else {
      throw Exception(
        'Failed to add task: ${result.statusCode}'
      );
    }
  }

  @override
  Future<Task> deleteTask(int id) async {
    final uri = Uri.parse(ApiEndpoints.deleteTask(id));
    final result = await http.delete(uri);
    if (result.statusCode == 200) {
      final decode = jsonDecode(result.body);
      final taskJson = decode['task'];
      final output = TaskModelResponse.fromMap(taskJson);
      return output.toEntity();
    } else {
      throw Exception(
        'Failed to delete task: ${result.statusCode}',
      );
    }
  }
}
