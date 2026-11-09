import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled1/presentation/features/tasks/controller/task_controller.dart';

class TaskListPage extends StatelessWidget {
   TaskListPage({super.key});
   final TaskController controller = Get.find<TaskController>();
  @override
  Widget build(BuildContext context) {
    final paddingSize = MediaQuery.sizeOf(context).width*0.03;
    final s10 = MediaQuery.sizeOf(context).width*0.02;
    final s20 = MediaQuery.sizeOf(context).width*0.035;
    final s25 = MediaQuery.sizeOf(context).width*0.06;
    final s35 = MediaQuery.sizeOf(context).width*0.08;
    final s40 = MediaQuery.sizeOf(context).width*0.1;
    final s80 = MediaQuery.sizeOf(context).width*0.28;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.all(paddingSize),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(Icons.check_box,color: Colors.deepPurpleAccent,size: s40,),
                  SizedBox(width: s10,),
                  Text("TaskFlow", style: GoogleFonts.aBeeZee(
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                  ),),
                  Spacer(),
                  Icon(Icons.notifications_outlined,size: s35,),
                  SizedBox(width: s10,),
                  Icon(Icons.account_circle_outlined,size: s35,)
                ],
              ),
              SizedBox(height: s35,),
              Row(
                children: [
                  Padding(
                    padding:  EdgeInsets.only(top: s10,right: s10,left: s10),
                    child: Text("Hii Jay",style: GoogleFonts.aBeeZee(
                      fontWeight: FontWeight.bold,
                      fontSize: 28,
                    ),),
                  )
                ],
              ),
              Row(
                children: [
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: s10),
                    child: Text("Stay productive and organized",style: GoogleFonts.aBeeZee(
                      fontWeight: FontWeight.bold,
                      fontSize: s20,
                      color: Colors.grey
                    ),),
                  )
                ],
              ),
              SizedBox(height: s25,),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    height: s80,
                    width: s80,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.receipt,color: Colors.deepPurpleAccent,),
                        Text("data",style: TextStyle(color: Colors.white),)
                      ],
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
