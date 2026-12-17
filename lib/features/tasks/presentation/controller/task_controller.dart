import 'package:get/get.dart';
import 'package:untitled1/features/tasks/domain/entities/task.dart';
import 'package:untitled1/features/tasks/domain/repositories/task_repository.dart';

class TaskController extends GetxController {
  final RxList<Task> tasks = <Task>[].obs;
  final RxList<Task> searchTasks = <Task>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isLoadingAddTask = false.obs;
  final RxBool isLoadingDeleteTask = false.obs;
  final RxBool isLoadingUpdatedTask = false.obs;
  final TaskRepository taskRepository;
  final searchToggle = false.obs;
  final Rx<DateTime> selectedDay = DateTime.now().obs;
  final Rx<DateTime> focusedDay = DateTime.now().obs;

  TaskController({required this.taskRepository});

  @override
  void onInit() {
    super.onInit();
    getTasks();
  }

  Future<void> getTasks() async {
    try {
      isLoading.value = true;
      final result = await taskRepository.getTasks();
      tasks.assignAll(result);
      searchTasks.assignAll(result);
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateTask(int id, bool isCompleted, DateTime dueDate) async {
    try {
      isLoadingUpdatedTask.value = true;
      final index = tasks.indexWhere((tasks) => tasks.id == id);
      if (index == -1) return;
      final currentTask = tasks[index];
      final updatedTask = await taskRepository.updateTask(
        id,
        currentTask.title,
        isCompleted,
        dueDate,
      );
      tasks[index] = updatedTask;
      final searchIndex = searchTasks.indexWhere((task) => task.id == id);
      if (searchIndex != -1) {
        searchTasks[searchIndex] = updatedTask;
      }
    } catch (e) {
      print(e.toString());
    } finally {
      isLoadingUpdatedTask.value = false;
    }
  }

  Future<void> addTask(String title) async {
    try {
      isLoadingAddTask.value = true;
      final result = await taskRepository.addTask(title);
      tasks.add(result);
      searchTasks.add(result);
    } catch (e) {
      print(e.toString());
    } finally {
      isLoadingAddTask.value = false;
    }
  }

  Future<void> deleteTask(int id) async {
    try {
      isLoadingDeleteTask.value = true;
      final result = await taskRepository.deleteTask(id);
      tasks.removeWhere((task) => task.id == result.id);
      searchTasks.removeWhere((task) => task.id == result.id);
    } catch (e) {
      print(e.toString());
    } finally {
      isLoadingDeleteTask.value = false;
    }
  }

  Future<void> search(String text) async {
    final result = tasks
        .where((task) => task.title.toLowerCase().contains(text.toLowerCase()))
        .toList();
    searchTasks.assignAll(result);
  }

  Future<void> toggle() async {
    searchToggle.value = !searchToggle.value;
  }

  void onSelectedDate(DateTime currentSelected, DateTime focusedSelected) {
    selectedDay.value = currentSelected;
    focusedDay.value = focusedSelected;
  }

  List<Task> getTaskForSelectedDay() {
    final results = tasks.where(
      (task) =>
          task.dueDate.day == selectedDay.value.day &&
          task.dueDate.month == selectedDay.value.month &&
          task.dueDate.year == selectedDay.value.year,
    ).toList();
    return results;
  }

}
