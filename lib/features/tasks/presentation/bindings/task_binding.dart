import 'package:get/get.dart';
import 'package:untitled1/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:untitled1/features/tasks/domain/repositories/task_repository.dart';
import 'package:untitled1/features/stats/pages/stats_controller.dart';
import 'package:untitled1/features/tasks/presentation/controller/task_controller.dart';

class TaskBinding extends Bindings{
  @override
  void dependencies() {
  Get.lazyPut<TaskRepository>(()=> TaskRepositoryImpl());
  Get.lazyPut<TaskController>(()=> TaskController(taskRepository: Get.find<TaskRepository>()));
  Get.lazyPut<StatsController>(()=> StatsController());
}}