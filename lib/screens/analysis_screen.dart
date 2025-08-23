import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
// import 'package:planzo/camera.dart';
import 'package:planzo_app/models/task_model.dart';
import 'package:planzo_app/screens/main_screen.dart';
import 'package:planzo_app/screens/screens2/cemara_screen.dart';
import 'package:planzo_app/screens/screens2/taskdetails_screen.dart';
import 'package:intl/intl.dart';

class AnalysisScreen extends StatefulWidget {
  const AnalysisScreen({super.key});

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  @override
  Widget build(BuildContext context) {
    Box<Task> taskBox = Hive.box<Task>('tasks');

    List<Task> totallist = taskBox.values.toList();

    List<Task> completedTasks =
        totallist.where((task) => task.isCompleted == true).toList();

    final dateFormat = DateFormat("d-MM-yyyy");

    List<Task> pendingTasks =
        totallist.where((task) {
          if (task.isCompleted == true) return false;

          try {
            if (task.enddate != null) {
              return dateFormat.parse(task.enddate!).isBefore(DateTime.now());
            } else {
              return dateFormat.parse(task.date).isBefore(DateTime.now());
            }
          } catch (e) {
            // Skip invalid dates
            return false;
          }
        }).toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(70),
          child: AppBar(
            iconTheme: IconThemeData(color: Colors.white),
            backgroundColor: Color(0xFF573179),
            centerTitle: true,
            title: Text(
              'Task Analysis',
              style: TextStyle(color: Colors.white, fontSize: 26),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(46)),
            ),
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(children: [
            TabBar(
              indicatorSize: TabBarIndicatorSize.tab,
              unselectedLabelColor: Colors.white,
              indicator: BoxDecoration(
                border: Border.all(color: Color(0xFF573179), width: 3),
                borderRadius: BorderRadius.circular(5),
              ),
              labelColor: Colors.white,
              indicatorColor: Colors.white,
              labelStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w500),
              tabs: [Tab(text: "Completed Tasks"), Tab(text: "Pending Tasks")],
            ),
            Expanded(
              child: TabBarView(children: [
                // Completed Tasks
                ListView.separated(
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 14,
                                height: 91,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF573179),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12),
                                    bottomLeft: Radius.circular(12),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    border: Border.all(
                                        color: const Color(0xFF573179),
                                        width: 2),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(4),
                                      bottomLeft: Radius.circular(4),
                                      topRight: Radius.circular(12),
                                      bottomRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            completedTasks[index].title,
                                            style: const TextStyle(
                                              fontSize: 20,
                                              color: Colors.white,
                                            ),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                        MyCemara()));
                                            },
                                            style: ElevatedButton.styleFrom(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 12, vertical: 10),
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  side: BorderSide(
                                                      color: Color(0xFF573179),
                                                      width: 4)),
                                              backgroundColor: Colors.black,
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(Icons.photo,
                                                    size: 25,
                                                    color: Colors.white),
                                                SizedBox(width: 8),
                                                Text(
                                                  "Upload",
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.normal),
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.edit_calendar_rounded,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            completedTasks[index].date
                                                .toString(),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text('Completed time: ${completedTasks[index].completetime}',style: TextStyle(color: Colors.white),),
                                          IconButton(onPressed: (){
                                            completedTasks[index].delete();
                                          }, icon:Icon(Icons.delete,color: Colors.white,)),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(height: 12),
                    itemCount: completedTasks.length),

                // Pending Tasks
                ListView.separated(
                    itemBuilder: (context, index) {
                      return Row(
                        children: [
                          Container(
                            width: 14,
                            height: 91,
                            decoration: const BoxDecoration(
                              color: Color(0xFF573179),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12),
                                bottomLeft: Radius.circular(12),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => Taskdetails(
                                            task: totallist[index])));
                              },
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  border: Border.all(
                                      color: const Color(0xFF573179),
                                      width: 2),
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(4),
                                    bottomLeft: Radius.circular(4),
                                    topRight: Radius.circular(12),
                                    bottomRight: Radius.circular(12),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          pendingTasks[index].title,
                                          style: const TextStyle(
                                            fontSize: 20,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.edit_calendar_rounded,
                                              color: Colors.white,
                                              size: 18,
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              pendingTasks[index]
                                                  .date
                                                  .toString(),
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 20,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemCount: pendingTasks.length),
              ]),
            )
          ]),
        ),
        ),
      );
  }
}



