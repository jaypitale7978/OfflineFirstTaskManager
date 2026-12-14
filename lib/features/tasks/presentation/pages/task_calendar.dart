import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:untitled1/features/tasks/presentation/controller/task_controller.dart';

class TaskCalendar extends StatefulWidget {
  const TaskCalendar({super.key});

  @override
  State<TaskCalendar> createState() => _TaskCalendarState();
}

class _TaskCalendarState extends State<TaskCalendar> {
  final controller = Get.find<TaskController>();

  @override
  Widget build(BuildContext context) {
    final paddingSize = MediaQuery.sizeOf(context).width * 0.03;
    final paddingSize2 = MediaQuery.sizeOf(context).height * 0.004;
    return Scaffold(
      appBar: AppBar(title: Text("Calendar")),
      body: Column(
        children: [
          Obx(
            () => TableCalendar(
              focusedDay: controller.focusedDay.value,
              firstDay: DateTime.utc(2026),
              lastDay: DateTime.utc(2099),
              selectedDayPredicate: (day) {
                return isSameDay(day, controller.selectedDay.value);
              },
              onDaySelected: controller.onSelectedDate,
            ),
          ),
          Expanded(
            child: Obx(() {
              final dailyTask = controller.getTaskForSelectedDay();
              if(dailyTask.isEmpty){
                return Center(child: Text("No task for this day,",style: const TextStyle(
                  color: Colors.black,
                  fontSize: 19,
                ),),);
              }
              return Padding(
                padding:  EdgeInsets.all(paddingSize),
                child: ListView.builder(
                  itemCount: dailyTask.length,
                  itemBuilder: (context, i) {
                    final task = dailyTask[i].title;
                    return Column(
                      children: [
                        Padding(
                          padding:  EdgeInsets.all(paddingSize2),
                          child: Row(
                            children: [
                              Icon(Icons.circle,size: 18,color: Colors.deepPurple,),
                              SizedBox(width: 4,),
                              Text(task,style: const TextStyle(
                                color: Colors.black,
                                fontSize: 19,
                              ),),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
