import 'package:untitled1/features/tasks/domain/entities/task.dart';

abstract class TaskRepository {
  Future <List<Task>> getTasks();
  Future<Task> updateTask(int id,String title,bool isCompleted,DateTime dueDate);
  Future<Task> addTask(String title);
  Future<Task> deleteTask(int id);
}