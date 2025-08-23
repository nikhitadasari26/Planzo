import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
import 'package:planzo_app/models/task_model.dart';
import 'package:intl/intl.dart';

Future<void> addSampleTasks() async {
  final taskBox = Hive.box<Task>('tasks');
  bool alreadyAdded = taskBox.values.any((task) => task.title == 'DBMS Assignment');
  if (!alreadyAdded) {
    await taskBox.addAll([
      Task(
        title: 'DBMS Assignment',
        description: 'Complete normalization problems from Unit 4.',
        date: '31-07-2025',
        time: '03:00 PM',
        timee: '05:00 PM',
        isreminded: true,
        priority: 'High',
        enddate: '2-08-2025'
      ),
      Task(
        title: 'Operating Systems Lecture',
        description: 'Watch lecture on process scheduling algorithms.',
        date: '26-07-2025',
        time: '10:00 AM',
        timee: '11:30 AM',
        isreminded: false,
        priority: 'Medium',
        enddate: '30-07-2025'
      ),
      Task(
        title: 'DSA Practice',
        description: 'Solve 3 Leetcode problems on Arrays.',
        date: '27-07-2025',
        time: '06:00 AM',
        timee: '08:00 AM',
        isreminded: false,
        priority: 'Medium',
        isCompleted: true,
        enddate: '04-08-2025'
      ),
      Task(
        title: 'Mini Project Research',
        description: 'Find IEEE papers related to IoT and AI.',
        date: '04-08-2025',
        time: '09:00 AM',
        timee: '10:30 AM',
        isreminded: true,
        priority: 'Low',
        enddate: '04-08-2025'
      ),
    ]);
  }
}

class TaskFilterHelper {
  static final DateFormat _formatter = DateFormat('d-MM-yyyy');
  static String _format(DateTime date) => _formatter.format(date);

  static Map<String, List<Task>> filterTasksSync(Box<Task> box) {
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day); 
    String tomorrowStr = _format(today.add(Duration(days: 1)));
    DateTime tomorrowDate = _formatter.parse(tomorrowStr);

    List<Task> todayTasks = [];
    List<Task> tomorrowTasks = [];
    List<Task> upcomingTasks = [];

    for (var task in box.values) {
      try {
        DateTime startDate = _formatter.parse(task.date);
        DateTime endDate = _formatter.parse(task.enddate!);

        if (!today.isBefore(startDate) && !today.isAfter(endDate)) {
          todayTasks.add(task);
        } else if (_formatter.format(startDate) == tomorrowStr) {
          tomorrowTasks.add(task);
        } else if (startDate.isAfter(tomorrowDate)) {
          upcomingTasks.add(task);
        }
      } catch (e) {
        debugPrint("Invalid date format in task: ${task.date} or ${task.enddate}");
      }
    }

    debugPrint('${todayTasks.length},\n ${tomorrowTasks.length},\n ${upcomingTasks.length}');

    return {
      'Today': todayTasks,
      'Tomorrow': tomorrowTasks,
      'Upcoming': upcomingTasks,
    };
  }
}
