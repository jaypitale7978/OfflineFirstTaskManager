class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'http://10.0.2.2:3000/api';
  static const String getAllTasks = '$baseUrl/tasks';

  static String putTask(int id) => '$baseUrl/tasks/$id';
  static const String addTask= '$baseUrl/tasks';
  static String deleteTask(int id)=>'$baseUrl/tasks/$id';
}