import 'package:flutter/material.dart';
import 'package:untitled1/features/stats/pages/all_time.dart';
import 'package:untitled1/features/stats/pages/this_month.dart';
import 'package:untitled1/features/stats/pages/this_week.dart';

class TaskStats extends StatefulWidget {
  const TaskStats({super.key});

  @override
  State<TaskStats> createState() => _TaskStatsState();
}

class _TaskStatsState extends State<TaskStats>
    with SingleTickerProviderStateMixin {
  List<Widget>  tabName  = const [
    Tab(text: "This Week"),
    Tab(text: "This Month"),
    Tab(text: "All Time"),
  ];
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: TabBar(
                        splashBorderRadius: BorderRadius.circular(50),
                        indicatorSize: TabBarIndicatorSize.tab,
                        tabAlignment: TabAlignment.fill,
                        indicator: BoxDecoration(
                          color: Colors.deepPurpleAccent.shade100,
                          borderRadius: BorderRadius.circular(50)
                        ),
                        dividerColor: Colors.transparent,
                        tabs: tabName,
                        controller: _tabController,
                        labelStyle:TextStyle(
                          fontSize: 18,
                          color: Colors.black
                        ) ,
                      ),
                    ),
                  )
                ]
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                  children: [
                ThisWeek(),
                ThisMonth(),
                AllTime()
              ]),
            )
          ],
        ),
      ),
    );
  }
}
