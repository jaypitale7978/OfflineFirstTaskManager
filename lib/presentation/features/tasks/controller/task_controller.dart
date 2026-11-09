import 'package:get/get.dart';
import 'package:untitled1/domain/entities/task.dart';

class TaskController extends GetxController {
  final RxList<Task> tasks = <Task>[
    Task(
      id: 1,
      taskName: "Work",
      isCompleted: false,
      title: "Complete Flutter UI",
    ),
    Task(
      id: 2,
      taskName: "Eat",
      isCompleted: false,
      title: "Eat Dinner",
    ),Task(
      id: 1,
      taskName: "Sleep",
      isCompleted: false,
      title: "Sleep At night",
    ),Task(
      id: 1,
      taskName: "Revision",
      isCompleted: false,
      title: "Revised All Topics",
    ),
  ].obs;
}
