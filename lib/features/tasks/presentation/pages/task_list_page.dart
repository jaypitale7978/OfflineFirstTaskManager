import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled1/features/tasks/domain/entities/task.dart';

import '../controller/task_controller.dart';

class TaskListPage extends StatelessWidget {
  TaskListPage({super.key});
  final TaskController controller = Get.find<TaskController>();
  final TextEditingController _textEditingController = TextEditingController();
  SearchController searchController = SearchController();

  @override
  Widget build(BuildContext context) {
    final paddingSize = MediaQuery.sizeOf(context).width * 0.03;
    final s10 = MediaQuery.sizeOf(context).width * 0.02;
    final s20 = MediaQuery.sizeOf(context).width * 0.035;
    final s25 = MediaQuery.sizeOf(context).width * 0.06;
    final s35 = MediaQuery.sizeOf(context).width * 0.08;
    final s40 = MediaQuery.sizeOf(context).width * 0.1;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(paddingSize),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(
                    Icons.check_box,
                    color: Colors.deepPurpleAccent,
                    size: s40,
                  ),
                  SizedBox(width: s10),
                  Text(
                    "TaskFlow",
                    style: GoogleFonts.aBeeZee(
                      fontWeight: FontWeight.bold,
                      fontSize: 28,
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.notifications_outlined, size: s35),
                  SizedBox(width: s10),
                  Icon(Icons.account_circle_outlined, size: s35),
                ],
              ),
              SizedBox(height: s35),
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: s10, right: s10, left: s10),
                    child: Text(
                      "Hii Jay",
                      style: GoogleFonts.aBeeZee(
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: s10),
                    child: Text(
                      "Stay productive and organized",
                      style: GoogleFonts.aBeeZee(
                        fontWeight: FontWeight.bold,
                        fontSize: s20,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: s25),
              Row(
                children: [
                  Grids(
                    icon: const Icon(
                      Icons.assignment,
                      color: Colors.deepPurpleAccent,
                      size: 24,
                    ),
                    color: Colors.grey.shade300,
                    text: Obx(
                          () => Text(
                        controller.tasks.length.toString(),
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ),
                    text2: Text(
                      "Total",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w500,
                        fontSize: s20,
                      ),
                    ),
                  ),
                  SizedBox(width: s10),
                  Grids(
                    icon: const Icon(
                      Icons.check_circle_outline_rounded,
                      color: Colors.green,
                      size: 24,
                    ),
                    color: Colors.green.shade100,
                    text: Obx(
                          () => Text(
                        controller.tasks
                            .where((task) => task.isCompleted)
                            .length
                            .toString(),
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ),
                    text2: Text(
                      "Completed",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w500,
                        fontSize: s20,
                      ),
                    ),
                  ),
                  SizedBox(width: s10),
                  Grids(
                    icon: const Icon(
                      Icons.schedule,
                      color: Colors.deepPurpleAccent,
                      size: 24,
                    ),
                    color: Colors.grey.shade300,
                    text: Obx(
                          () => Text(
                        controller.tasks
                            .where((task) => !task.isCompleted)
                            .length
                            .toString(),
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ),
                    text2: Text(
                      "Pending",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w500,
                        fontSize: s20,
                      ),
                    ),
                  ),
                ],
              ),
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (controller.searchToggle.value)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10.0),
                          child: SearchBar(
                            controller: searchController,
                            hintText: 'Search For Tasks',
                            elevation: WidgetStatePropertyAll(1),
                            onChanged: (value) {
                              controller.search(searchController.text.trim());
                            },
                          ),
                        ),
                      )
                    else
                      Text("My Tasks", style: TextStyle(fontSize: 20)),
                    IconButton(
                      onPressed: () {
                        controller.toggle();
                        if(!controller.searchToggle.value){
                          searchController.clear();
                          controller.search('');
                        }
                      },
                      icon: Icon(
                          controller.searchToggle.value?
                          Icons.close : Icons.search),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return Center(child: CircularProgressIndicator());
                  } else if (controller.searchTasks.isEmpty) {
                    return Center(
                      child: Text(
                        "No Tasks Found",
                        style: GoogleFonts.aBeeZee(fontSize: 22),
                      ),
                    );
                  }
                  return ListView.builder(
                    itemCount: controller.searchTasks.length,
                    itemBuilder: (context, i) {
                      final data = controller.searchTasks[i];
                      return Row(
                        key: ValueKey(data.id),
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            data.title,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 19,
                            ),
                          ),
                          Spacer(),
                          Checkbox(
                            activeColor: Colors.deepPurple,
                            checkColor: Colors.white,
                            value: data.isCompleted,
                            onChanged: (value) {
                              controller.updateTask(
                                data.id,
                                value ?? false,
                                data.dueDate,
                              );
                            },
                          ),
                          GestureDetector(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return Dialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(s10),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(18.0),
                                          child: Row(
                                            children: [
                                              Center(
                                                child: Text(
                                                  "You want to delete task?",
                                                  style: GoogleFonts.aBeeZee(
                                                    fontSize: 20,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 8.0,
                                            right: 10,
                                            bottom: 10,
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              ElevatedButton(
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                style: ButtonStyle(
                                                  backgroundColor:
                                                      WidgetStatePropertyAll(
                                                        Colors.redAccent,
                                                      ),
                                                ),
                                                child: Text(
                                                  "Cancel",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              Obx(
                                                () => ElevatedButton(
                                                  onPressed:
                                                      controller
                                                          .isLoadingDeleteTask
                                                          .value
                                                      ? null
                                                      : () async {
                                                          await controller
                                                              .deleteTask(
                                                                data.id,
                                                              );
                                                          Navigator.pop(
                                                            context,
                                                          );
                                                        },
                                                  style: const ButtonStyle(
                                                    backgroundColor:
                                                        WidgetStatePropertyAll(
                                                          Colors
                                                              .deepPurpleAccent,
                                                        ),
                                                  ),
                                                  child:
                                                      controller
                                                          .isLoadingDeleteTask
                                                          .value
                                                      ? const SizedBox(
                                                          height: 20,
                                                          width: 20,
                                                          child:
                                                              CircularProgressIndicator(
                                                                color: Colors
                                                                    .white,
                                                                strokeWidth: 2,
                                                              ),
                                                        )
                                                      : const Text(
                                                          "Yes",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                            child: Icon(Icons.delete, color: Colors.deepPurple),
                          ),
                        ],
                      );
                    },
                  );
                }),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  FloatingActionButton(
                    child: Icon(Icons.add, size: 35),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return Dialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(s10),
                            ),
                            insetPadding: EdgeInsets.symmetric(horizontal: s10),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10.0,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Add New Task",
                                        style: GoogleFonts.aBeeZee(
                                          fontSize: 20,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    child: Row(
                                      children: [
                                        Text(
                                          "Title:-",
                                          style: GoogleFonts.aBeeZee(
                                            fontSize: 16,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Expanded(
                                          child: TextField(
                                            decoration: InputDecoration(
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 4,
                                                  ),
                                              border: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color:
                                                      Colors.deepPurpleAccent,
                                                ),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color:
                                                      Colors.deepPurpleAccent,
                                                ),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color:
                                                      Colors.deepPurpleAccent,
                                                ),
                                              ),
                                            ),
                                            controller: _textEditingController,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: 8.0,
                                      right: 10,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        ElevatedButton(
                                          style: ButtonStyle(
                                            backgroundColor:
                                                WidgetStatePropertyAll(
                                                  Colors.redAccent,
                                                ),
                                          ),
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child: Text(
                                            "Cancel",
                                            style: TextStyle(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Obx(
                                          () => ElevatedButton(
                                            style: ButtonStyle(
                                              backgroundColor:
                                                  WidgetStatePropertyAll(
                                                    Colors.deepPurpleAccent,
                                                  ),
                                            ),
                                            onPressed:
                                                controller
                                                    .isLoadingAddTask
                                                    .value
                                                ? null
                                                : () async {
                                                    final title =
                                                        _textEditingController
                                                            .text
                                                            .trim();
                                                    if (title.isEmpty) return;
                                                    await controller.addTask(
                                                      title,
                                                    );
                                                    _textEditingController
                                                        .clear();
                                                    Navigator.pop(context);
                                                  },

                                            child:
                                                controller
                                                    .isLoadingAddTask
                                                    .value
                                                ? const SizedBox(
                                                    width: 30,
                                                    height: 30,
                                                    child: Center(
                                                      child:
                                                          CircularProgressIndicator(
                                                            color: Colors.white,
                                                          ),
                                                    ),
                                                  )
                                                : Text(
                                                    "Save",
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Grids extends StatelessWidget {
  final Widget text;
  final Widget? text2;
  final Icon icon;
  final Color? color;
  const Grids({
    super.key,
    required this.text,
    required this.icon,
    required this.text2,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final s80 = MediaQuery.sizeOf(context).width * 0.27;
    final s85 = MediaQuery.sizeOf(context).width * 0.28;
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Card(
          elevation: 1,
          child: Container(
            height: s80,
            width: s85,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    maxRadius: 15,
                    backgroundColor: color ?? Colors.transparent,
                    child: icon,
                  ),
                  text,
                  ?text2,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
