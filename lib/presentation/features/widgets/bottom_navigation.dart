import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled1/presentation/features/pages/task_calendar.dart';
import 'package:untitled1/presentation/features/pages/task_list_page.dart';
import 'package:untitled1/presentation/features/pages/task_setting.dart';
import 'package:untitled1/presentation/features/pages/task_stats.dart';
import 'package:untitled1/presentation/features/tasks/controller/bottom_navigation_controller.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  List<Widget> pages = [
    TaskListPage(),
    TaskCalendar(),
    TaskStats(),
    TaskSetting()
  ];
  final BottomNavigationController controller = BottomNavigationController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx((){
       return pages[controller.currentIndex];
      }),
      bottomNavigationBar: Obx(
        ()=> BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.deepPurpleAccent.shade700,
          unselectedItemColor: Colors.black,
          selectedLabelStyle: TextStyle(color: Colors.deepPurpleAccent.shade700),
          unselectedLabelStyle: TextStyle(color: Colors.black),
          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_month_outlined,),label: "Calendar"),
            BottomNavigationBarItem(icon: Icon(Icons.query_stats_outlined,),label: "Stats"),
            BottomNavigationBarItem(icon: Icon(Icons.settings,),label: "Settings"),
            ],
          currentIndex: controller.currentIndex,
          onTap: controller.indexChanging,
        ),
      ),
    );
  }
}
