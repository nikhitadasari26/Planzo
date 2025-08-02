
import 'package:hive/hive.dart';

part 'task_model.g.dart'; 

@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String description;

  @HiveField(2)
  String date;

  @HiveField(3)
  String time;
  @HiveField(4)
  String timee;
  @HiveField(5)
  bool isCompleted;
  @HiveField(6)
  bool isreminded;
   @HiveField(7)
   String priority;
  @HiveField(8)
   String? completetime;
  @HiveField(9)
   String ?enddate;
  Task({
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.timee,
    this.isCompleted = false,
    required this.isreminded,
    required this.priority,
    this.completetime,
   this.enddate,
  });
}

