import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled1/features/stats/pages/stats_controller.dart';
import 'package:untitled1/features/tasks/presentation/widgets/grids.dart';

class ThisWeek extends StatefulWidget {
  const ThisWeek({super.key});

  @override
  State<ThisWeek> createState() => _ThisWeekState();
}

class _ThisWeekState extends State<ThisWeek>
    with SingleTickerProviderStateMixin {
  final controller = Get.find<StatsController>();

  @override
  Widget build(BuildContext context) {
    final s20 = MediaQuery.sizeOf(context).width * 0.035;
    final cWidth = MediaQuery.sizeOf(context).width * 1;
    final cHeight = MediaQuery.sizeOf(context).height * 0.15;
    final cPaddingWidth = MediaQuery.sizeOf(context).width * 0.038;
    final cPaddingHeight = MediaQuery.sizeOf(context).width * 0.038;


    return Scaffold(
      body:
      Obx(
        () => Column(
          children: [
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Grids(
                  text: Text(
                    controller.getWeekCount.toString(),
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  icon: Icon(Icons.assignment, color: Colors.deepPurpleAccent),
                  color: Colors.grey.shade300,
                  text2: Text(
                    "Total",
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                      fontSize: s20,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Grids(
                  text: Text(
                    controller.getComplete.toString(),
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  icon: Icon(
                    Icons.check_circle_outline_rounded,
                    color: Colors.green,
                  ),
                  color: Colors.grey.shade300,
                  text2: Text(
                    "Completed",
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                      fontSize: s20,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Grids(
                  text: Text(
                    controller.getPending.toString(),
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  icon: Icon(Icons.schedule, color: Colors.deepPurpleAccent),
                  color: Colors.grey.shade300,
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

            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: cPaddingWidth,
                vertical: cPaddingHeight,
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.deepPurpleAccent.shade100,
                ),
                width: cWidth,
                height: cHeight,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          begin: 0,
                          end: controller.getWeekPercentage,
                        ),
                        duration: const Duration(milliseconds: 800),
                        curve: Curves.easeInOut,
                        builder: (context, value, child) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 18.0),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                SizedBox(
                                  height: 150,
                                  width: 110,
                                  child: CircularProgressIndicator(
                                    value: value,
                                    strokeWidth: 7,
                                    backgroundColor: Colors.white24,
                                    color: Colors.white,
                                    strokeCap: StrokeCap.butt,
                                  ),
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '${(value * 100).toStringAsFixed(0)}%',
                                      style: const TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const Text(
                                      'Completed',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Completion",style: TextStyle(
                              color: Colors.white,
                              fontSize: 16
                            ),),

                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Text(controller.getComplete.toString(),style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                fontWeight: FontWeight.bold
                              )),
                            )
                          ],
                        ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Pending",style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16
                              ),),

                              Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Text(controller.getPending.toString(),style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold
                                )),
                              )
                            ],
                          ),
                          Row(
                            children: [
                              Flexible(
                                child: Text("You are making progress keep going",style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14
                                )),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: cPaddingWidth),
              child: Container(
                height: cHeight,
                width: cWidth,
                decoration: BoxDecoration(
                  color: Colors.deepPurpleAccent.shade100,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0,top: 5),
                      child: Text(
                        "Weekly Activity",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 19,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 2.0,left: 8),
                      child: Text(
                        "Task Complete Each Day",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
