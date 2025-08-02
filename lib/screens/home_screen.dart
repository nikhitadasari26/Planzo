import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';
import 'package:planzo_app/models/logindata.dart';
import 'package:planzo_app/models/taskinput.dart';
import 'package:planzo_app/screens/create_task.dart';
import 'package:planzo_app/screens/screens2/notification_screen.dart';
import 'package:planzo_app/screens/screens2/profile_screen.dart';
import 'package:planzo_app/models/task_model.dart';
import 'package:planzo_app/screens/screens2/taskdetails_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchcntrl = TextEditingController();
  String profileimg = matched[0].profileurl;
  final Box<Task> taskBox = Hive.box<Task>('tasks');
  Map<String, List<Task>> filteredTasks = {};
  List<Task> _searchResult = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        toolbarHeight: 144,
        backgroundColor: const Color(0xFF573179),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(54)),
        ),
        title: Column(
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    ' Plan Your Day,\n   Achieve Your Goals',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Notifscreen()),
                      );
                    });
                  },
                  child: Icon(
                    Icons.notifications,
                    color: Colors.white,
                    size: 36,
                  ),
                ),
                SizedBox(width: 12),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyProfilePage()),
                    );
                  },
                  child: ClipOval(
                    child: Image.network(
                      profileimg,
                      height: 54,
                      width: 54,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 44,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextField(
                  controller: _searchcntrl,
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Search task...',
                    hintStyle: TextStyle(color: Colors.white, fontSize: 18),
                    prefixIcon: Icon(Icons.search, color: Colors.white),
                  ),
                  onChanged: (val) {
                    setState(() {
                      if (val.isEmpty) {
                        _searchResult.clear();
                      } else {
                        _searchResult =
                            taskBox.values.where((task) {
                              String dayPart = task.date
                                  .split('-')[0]
                                  .replaceFirst(RegExp('^0+'), '');
                              String searchVal = val.trim().replaceFirst(
                                RegExp('^0+'),
                                '',
                              );

                              return task.title.toLowerCase().contains(
                                    val.toLowerCase(),
                                  ) ||
                                  dayPart == searchVal;
                            }).toList();
                      }
                    });
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: taskBox.listenable(),
        builder: (context, Box<Task> box, _) {
          final filteredTasks = TaskFilterHelper.filterTasksSync(box);

          int completesToday =
              (filteredTasks['Today'] ?? [])
                  .where((task) => task.isCompleted)
                  .length;
          int totalToday = (filteredTasks['Today'] ?? []).length;
          double percent = totalToday == 0 ? 0.0 : completesToday / totalToday;
          String progressmsg = '';
          if (percent == 0) {
            progressmsg = "Let’s kick things off! ⏳";
          } else if (percent < 0.25 && percent > 0) {
            progressmsg = "Just getting started. Let's go! 🔄";
          } else if (percent > 0.25 && percent < 0.5) {
            progressmsg = "You're picking up speed!⚡ ";
          } else if (percent == 0.5) {
            progressmsg = 'Halfway there. Keep the energy up! 💪';
          } else if (percent > 0.5 && percent < 1) {
            progressmsg = 'Almost there, keep it up!🚀';
          } else {
            progressmsg = 'You nailed every task! 🏆';
          }
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Progress',
                            style: const TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              'See All',
                              style: const TextStyle(
                                fontSize: 18,
                                color: Colors.white38,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Color(0xFF573179),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            top: 8,
                          ),
                          child: Column(
                            spacing: 4,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Daily Task',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                '$completesToday / $totalToday Task Completed',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 15,
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    progressmsg,
                                    style: TextStyle(color: Colors.white54),
                                  ),
                                  Text(
                                    '${(percent * 100).toInt()}%  ',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                              LinearPercentIndicator(
                                width: MediaQuery.of(context).size.width * 0.8,
                                lineHeight: 18,
                                percent: percent.clamp(0.0, 1.0),
                                backgroundColor: Colors.white24,
                                progressColor: Color(0xFF573179),
                                barRadius: Radius.circular(12),
                                padding: EdgeInsets.zero,
                              ),
                              SizedBox(height: 8),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child:
                      _searchResult.isNotEmpty
                          ? (_searchResult.isNotEmpty
                              ? ListView.builder(
                                itemCount: _searchResult.length,
                                itemBuilder: (context, index) {
                                  return _buildTaskCard(_searchResult[index]);
                                },
                              )
                              : Center(
                                child: Text(
                                  "No task found!",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ))
                          : ListView(
                            children: [
                              _buildSection(
                                "Today's Task",
                                filteredTasks['Today'] ?? [],
                              ),
                              _buildSection(
                                'Tomorrow Task',
                                filteredTasks['Tomorrow'] ?? [],
                              ),
                              _buildSection(
                                'Upcoming Tasks',
                                filteredTasks['Upcoming'] ?? [],
                              ),
                            ],
                          ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF573179),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MyCreateTask()),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildSection(String title, List<Task> tasks) {
    if (tasks.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        spacing: 4,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return _buildTaskCard(task);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(Task task) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Taskdetails(task: task)),
          );
        },
        child: Row(
          children: [
            Container(
              width: 14,
              height: 80,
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
                  border: Border.all(color: const Color(0xFF573179), width: 2),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(4),
                    bottomLeft: Radius.circular(4),
                    topRight: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task.title,
                          style: const TextStyle(
                            fontSize: 16,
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
                              task.date,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                            if (task.enddate != task.date) ...{
                              Text(
                                ' / ${task.enddate}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                            },
                          ],
                        ),
                      ],
                    ),
                    Transform.scale(
                      scale: 1.4,
                      child: IgnorePointer(
                        child: Checkbox(
                          value: task.isCompleted,
                          onChanged: null,
                          activeColor: Color(0xFF573179),
                          checkColor: Colors.white,
                          fillColor: WidgetStateProperty.resolveWith<Color>((
                            states,
                          ) {
                            if (task.isCompleted) {
                              return Color(0xFF573179);
                            } else {
                              return Colors.black;
                            }
                          }),
                          shape: const CircleBorder(),
                          side: const BorderSide(color: Colors.white, width: 2),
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
