import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled1/presentation/features/tasks/controller/task_controller.dart';

class TaskListPage extends StatelessWidget {
  TaskListPage({super.key});
  final TaskController controller = Get.find<TaskController>();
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
            mainAxisSize: MainAxisSize.min,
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
                    icon: Icon(Icons.assignment,color: Colors.deepPurpleAccent,size: 24,),color: Colors.grey.shade300,
                    text: Text(
                      "12",
                      style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 22),
                    ),
                    text2: Text(
                      "Total",
                      style: TextStyle(color: Colors.grey.shade700,fontWeight: FontWeight.w500,fontSize: s20),
                    ),
                  ),
                  SizedBox(width: s10,),
                  Grids(
                    icon: Icon(Icons.check_circle_outline_rounded,color: Colors.green,size: 24,),color: Colors.green.shade100,
                    text: Text(
                      "5",
                      style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 22),
                    ),
                    text2: Text(
                      "Completed",
                      style: TextStyle(color: Colors.grey.shade700,fontWeight: FontWeight.w500,fontSize: s20),
                    ),
                  ),
                  SizedBox(width: s10,),
                  Grids(
                    icon: Icon(Icons.schedule,color: Colors.deepPurpleAccent,size: 24,),color: Colors.grey.shade300,
                    text: Text(
                      "7",
                      style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 22),
                    ),
                    text2: Text(
                      "Pending",
                      style: TextStyle(color: Colors.grey.shade700,fontWeight: FontWeight.w500,fontSize: s20),
                    ),
                  ),
                ],
              )

            ],
          ),
        ),
      ),
    );
  }
}

class Grids extends StatelessWidget {
  final Text text;
  final Text text2;
  final Icon icon;
  final Color ? color;
  const Grids({
    super.key,
    required this.text,
    required this.icon,
    required this.text2,
     this.color
  });

  @override
  Widget build(BuildContext context) {
    final s80 = MediaQuery.sizeOf(context).width * 0.27;
    final s85 = MediaQuery.sizeOf(context).width * 0.28;
    return  Row(
      mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Card(
            elevation: 1,
            child: Container(
              height: s80,
              width: s85,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [CircleAvatar(
                    maxRadius: 15,
                      backgroundColor: color ?? Colors.transparent,
                      child: icon), text, text2],
                ),
              ),
            ),
          ),
        ],
      );
  }
}
