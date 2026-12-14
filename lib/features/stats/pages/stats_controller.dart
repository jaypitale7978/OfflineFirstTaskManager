import 'package:get/get.dart';
import 'package:untitled1/features/tasks/presentation/controller/task_controller.dart';

import '../../tasks/domain/entities/task.dart';

class StatsController extends GetxController {
  final TaskController taskController = Get.find<TaskController>();
final RxList<Task>weekTasks = <Task>[].obs;
final RxList<Task>monthTasks = <Task>[].obs;
final RxList<Task>allTasks = <Task>[].obs;
  @override
  void onInit() {
    super.onInit();
    getWeeklyTask();
    getWeeklyTask();
  }

  void getWeeklyTask() {
    final cd = DateTime.now();
    final startOfWeek = DateTime(
      cd.year,
      cd.month,
      cd.day,
    ).subtract(Duration(days: cd.weekday - 1));
    final endOfWeek = startOfWeek.add(Duration(days: 7));
     weekTasks.assignAll((taskController.tasks).where((t){
      return !t.dueDate.isBefore(startOfWeek) && t.dueDate.isBefore(endOfWeek);
    }));
  }

  void getMonthTasks(){
    final now = DateTime.now();
    final startOfMonth = DateTime(
      now.year,
      now.month,
      1
    );
    final endOfMonth = DateTime(
      now.year,
      now.month+1,
      1
    );
    monthTasks.assignAll(taskController.tasks.where((t){
      return !t.dueDate.isBefore(startOfMonth) && t.dueDate.isBefore(endOfMonth);
    }));
  }
  void getAllTasks(){
    return allTasks.assignAll(taskController.tasks);
  }
}
