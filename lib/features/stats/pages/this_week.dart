import 'package:flutter/material.dart';
import 'package:untitled1/features/tasks/presentation/widgets/grids.dart';

class ThisWeek extends StatefulWidget {
  const ThisWeek({super.key});

  @override
  State<ThisWeek> createState() => _ThisWeekState();
}

class _ThisWeekState extends State<ThisWeek> {
  @override
  Widget build(BuildContext context) {
    final s20 = MediaQuery.sizeOf(context).width * 0.035;
    final cWidth = MediaQuery.sizeOf(context).width * 1;
    final cHeight = MediaQuery.sizeOf(context).height * 0.15;
    final cPaddingWidth = MediaQuery.sizeOf(context).width * 0.038;
    final cPaddingHeight = MediaQuery.sizeOf(context).width * 0.038;
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Grids(
                text: Text(
                  "0",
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
                  "0",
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
                  "0",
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
                color: Colors.purpleAccent,
              ),
              width: cWidth,
              height: cHeight,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(child: Center(child: Text("data"))),
                  VerticalDivider(
                    width: 2,
                    thickness: 2,
                    indent: 20,
                    endIndent: 20,
                    color: Colors.grey,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Completion Rate"),
                        Text("Completion Rate"),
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
                color: Colors.purpleAccent,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Weekly Tasks",
                          style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          ),
                        ),
                        Text(
                          "Tasks per day",
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontWeight: FontWeight.w500,
                            fontSize: s20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
