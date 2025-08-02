import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:planzo_app/models/task_model.dart';
import 'package:planzo_app/screens/main_screen.dart';
import 'package:planzo_app/screens/screens2/taskdetails_screen.dart';

class Notifscreen extends StatefulWidget {
  const Notifscreen({super.key});

  @override
  State<Notifscreen> createState() => _NotifscreenState();
}

class _NotifscreenState extends State<Notifscreen> {
  @override
  Widget build(BuildContext context) {
    Box<Task> taskBox = Hive.box<Task>('tasks');
    List<Task> tasklist = taskBox.values.toList();

    final dateFormat = DateFormat("dd-MM-yyyy");
    final now = DateTime.now();
    final todayStr = DateFormat('dd-MM-yyyy').format(now);
    final yesterdayStr = DateFormat('dd-MM-yyyy').format(now.subtract(const Duration(days: 1)));

    List<Task> pendingTasks = tasklist.where((task) {
      if (task.isCompleted == true) return false;
      try {
        if (task.enddate != null) {
          return dateFormat.parse(task.enddate!).isBefore(now);
        } else {
          return dateFormat.parse(task.date).isBefore(now);
        }
      } catch (e) {
        return false;
      }
    }).toList();

    List<Task> todayTasks = [];
    List<Task> yesterdayTasks = [];
    Map<String, List<Task>> olderTasks = {};

    for (var task in pendingTasks) {
      try {
        DateTime taskDate = dateFormat.parse(task.date);
        String taskDateFormatted = DateFormat('dd-MM-yyyy').format(taskDate);

        if (taskDateFormatted == todayStr) {
          todayTasks.add(task);
        } else if (taskDateFormatted == yesterdayStr) {
          yesterdayTasks.add(task);
        } else {
          olderTasks.putIfAbsent(taskDateFormatted, () => []).add(task);
        }
      } catch (e) {
        continue;
      }
    }

    List<Widget> buildTaskSection(String label, List<Task> tasks, bool isToday) {
      if (tasks.isEmpty) return [];

      tasks = tasks.reversed.toList();
      List<Widget> widgets = [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(
            label == todayStr
                ? "Today"
                : label == yesterdayStr
                    ? "Yesterday"
                    : "On $label",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ];

      for (var task in tasks) {
        TimeOfDay? taskTime;
        try {
          final parsedTime = DateFormat.jm().parse(task.time);
          taskTime = TimeOfDay.fromDateTime(parsedTime);
        } catch (_) {
          taskTime = null;
        }

        final nowTime = TimeOfDay.now();
        bool isTimeToStart = false;
        if (isToday && taskTime != null) {
          isTimeToStart =
              taskTime.hour == nowTime.hour && taskTime.minute == nowTime.minute;
        }

        widgets.add(
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF573179),
              borderRadius: BorderRadius.circular(24),
            ),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Taskdetails(task: task),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 6, horizontal: 10),
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      isTimeToStart
                          ? "Hey, It's time to start your task!"
                          : "It's already late, you haven't completed your Task",
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                  Text(
                    task.title,
                    style: const TextStyle(color: Colors.white, fontSize: 20),
                  ),
                  Text(
                    task.date,
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  Text(
                    task.time,
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        );
      }

      return widgets;
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: const Color(0xFF573179),
          centerTitle: true,
          title: const Text(
            'Notifications',
            style: TextStyle(color: Colors.white, fontSize: 26),
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(46)),
          ),
          leading: Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: GestureDetector(
              onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MyMainScreen())),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2.5),
                ),
                child: const Icon(Icons.arrow_back, size: 20),
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...buildTaskSection(todayStr, todayTasks, true),
            ...buildTaskSection(yesterdayStr, yesterdayTasks, false),
            ...(() {
              final entries = olderTasks.entries.toList();
              entries.sort((a, b) => b.key.compareTo(a.key));
              return entries
                  .expand(
                      (entry) => buildTaskSection(entry.key, entry.value, false))
                  .toList();
            })(),
          ],
        ),
      ),
    );
  }
}
