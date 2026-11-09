import 'package:get/get.dart';
import 'package:untitled1/presentation/features/tasks/controller/task_controller.dart';

class TaskBinding extends Bindings{
  @override
  void dependencies() {
  Get.lazyPut<TaskController>(()=> TaskController());
  }

}