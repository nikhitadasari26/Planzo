import 'package:flutter/material.dart';
import 'package:date_picker_timeline/date_picker_timeline.dart';
//import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';
import 'package:planzo_app/models/task_model.dart';
import 'package:hive/hive.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MyCreateTask extends StatefulWidget {
  const MyCreateTask({super.key});

  @override
  State<MyCreateTask> createState() => _MyCreateTaskState();
}

class _MyCreateTaskState extends State<MyCreateTask> {
  DateTime _selectedDate = DateTime.now();
  DateTime _selectedDateend = DateTime.now();
  final DatePickerController _controller = DatePickerController();
  final DatePickerController _controllerend = DatePickerController();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  bool _enddatevisible = false;
  TimeOfDay? _selectedTime;
  TimeOfDay? _endTime;
  bool _isremind = true;
  String _priority = '';
  final Color selectedColor = Color(0xFF573179);

  Widget priorityButton(String label) {
    final bool isSelected = _priority == label;
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: isSelected ? selectedColor : Colors.transparent,
        minimumSize: Size(100, 40),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: Color(0xFF573179), width: 2),
        ),
      ),
      onPressed: () {
        setState(() {
          _priority = label;
        });
      },
      child: Text(label, style: TextStyle(fontSize: 14)),
    );
  }

  String _formatTimeOfDay(BuildContext context, TimeOfDay? time) {
    if (time == null) return '';
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return TimeOfDay.fromDateTime(dt).format(context);
  }

  String _formateToDMY(BuildContext context, String dates) {
    return dates.split(" ").first.split("-").reversed.join("-");
  }

  void _addTask() {
    final taskBox = Hive.box<Task>('tasks');
    final actualEndDate =
        (_enddatevisible && _selectedDateend != _selectedDate)
            ? _selectedDateend
            : _selectedDate;
    final newTask = Task(
      title: _titleController.text,
      description: _descriptionController.text,
      date: _formateToDMY(context, _selectedDate.toString()),
      time: _formatTimeOfDay(context, _selectedTime),
      timee: _formatTimeOfDay(context, _endTime),
      isreminded: _isremind,
      priority: _priority,
      enddate: _formateToDMY(context, actualEndDate.toString()),
    );
    taskBox.add(newTask);
    debugPrint(
      'Task added: ${newTask.title} \n ${newTask.description}\n ${newTask.date}\n ${newTask.time}\n ${newTask.timee} \n ${newTask.enddate}',
    );
    _titleController.clear();
    _descriptionController.clear();
    _selectedTime = null;
    _endTime = null;
    _priority = '';
    _isremind = true;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: Color(0xFF573179),
          centerTitle: true,
          title: Text(
            'Create a Task',
            style: TextStyle(color: Colors.white, fontSize: 26),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(46)),
          ),
          leading: Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2.5),
                ),
                child: Icon(Icons.arrow_back, color: Colors.white, size: 20),
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 16,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Divider(color: Colors.white24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDate = _selectedDate.subtract(
                          Duration(days: 4),
                        );
                        _controller.animateToDate(_selectedDate);
                      });
                    },
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Text(
                    DateFormat('EEE, dd MMM yyyy').format(_selectedDate),
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  const SizedBox(width: 14),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDate = _selectedDate.add(Duration(days: 4));
                        _controller.animateToDate(_selectedDate);
                      });
                    },
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 100,
                child: DatePicker(
                  DateTime.now(),
                  initialSelectedDate: _selectedDate,
                  controller: _controller,
                  daysCount: 365 * 5,
                  selectionColor: Colors.white24,
                  selectedTextColor: Colors.white,
                  deactivatedColor: Colors.white30,
                  dateTextStyle: TextStyle(
                    color: Colors.white60,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  dayTextStyle: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  monthTextStyle: TextStyle(
                    color: Colors.white38,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  onDateChange: (newDate) {
                    setState(() {
                      _selectedDate = newDate;
                    });
                  },
                ),
              ),
              const Divider(color: Colors.white24),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _enddatevisible = !_enddatevisible;
                      });
                    },
                    child: Text(
                      'End Date',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  Visibility(
                    visible: _enddatevisible,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedDateend = _selectedDateend.subtract(
                                    Duration(days: 4),
                                  );
                                  _controller.animateToDate(_selectedDateend);
                                });
                              },
                              child: Icon(
                                Icons.arrow_back_ios,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Text(
                              DateFormat(
                                'EEE, dd MMM yyyy',
                              ).format(_selectedDateend),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(width: 14),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedDateend = _selectedDateend.add(
                                    Duration(days: 4),
                                  );
                                  _controllerend.animateToDate(
                                    _selectedDateend,
                                  );
                                });
                              },
                              child: Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 100,
                          child: DatePicker(
                            _selectedDate,
                            initialSelectedDate: _selectedDate,
                            controller: _controllerend,
                            daysCount: 365 * 5,
                            selectionColor: Colors.white24,
                            selectedTextColor: Colors.white,
                            deactivatedColor: Colors.white30,
                            dateTextStyle: TextStyle(
                              color: Colors.white60,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            dayTextStyle: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            monthTextStyle: TextStyle(
                              color: Colors.white38,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            onDateChange: (newDate) {
                              setState(() {
                                _selectedDateend = newDate;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // const Divider(color: Colors.white24),
              Text(
                " Schedule",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              Container(
                height: 60,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xFF573179), width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: _titleController,
                    style: TextStyle(fontSize: 16, color: Colors.white),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Name',
                      hintStyle: TextStyle(color: Colors.white70),
                    ),
                  ),
                ),
              ),
              Container(
                height: 130,
                width: double.infinity,
                decoration: BoxDecoration(
                  //color: Color(0xFF573179),
                  border: Border.all(color: Color(0xFF573179), width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: _descriptionController,
                    style: TextStyle(fontSize: 16, color: Colors.white),
                    maxLines: 6,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Description',
                      hintStyle: TextStyle(color: Colors.white70),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "  Start Time",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      Container(
                        height: 50,
                        width: 180,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Color(0xFF573179),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: GestureDetector(
                            onTap: () async {
                              _selectedTime = await showTimePicker(
                                builder: (context, child) {
                                  return Theme(
                                    data: ThemeData(
                                      timePickerTheme: TimePickerThemeData(
                                        backgroundColor: Color(0xFF6A4C9C),
                                        cancelButtonStyle: ButtonStyle(
                                          backgroundColor:
                                              WidgetStatePropertyAll(
                                                Colors.black,
                                              ),
                                        ),
                                        confirmButtonStyle: ButtonStyle(
                                          backgroundColor:
                                              WidgetStatePropertyAll(
                                                Colors.black,
                                              ),
                                        ),
                                        hourMinuteTextColor: Colors.white,
                                        hourMinuteColor: Colors.black,
                                        dayPeriodTextColor: Colors.white,
                                        dayPeriodColor: Colors.black,
                                        helpTextStyle: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        entryModeIconColor: Colors.white,
                                      ),
                                      textButtonTheme: TextButtonThemeData(
                                        style: ButtonStyle(
                                          backgroundColor:
                                              WidgetStatePropertyAll<Color>(
                                                Colors.black,
                                              ),
                                          foregroundColor:
                                              WidgetStatePropertyAll<Color>(
                                                Colors.white,
                                              ),
                                          padding: WidgetStatePropertyAll(
                                            EdgeInsets.symmetric(
                                              horizontal: 20,
                                              vertical: 10,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    child: child!,
                                  );
                                },
                                context: context,
                                initialTime: TimeOfDay.now(),
                              );
                              if (_selectedTime != null) {
                                setState(() {});
                              }
                            },
                            child: Row(
                              children: [
                                Icon(
                                  FontAwesomeIcons.clock,
                                  color: Colors.white70,
                                  size: 22,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  _selectedTime != null
                                      ? '${_selectedTime!.hour} : ${_selectedTime!.minute} : ${_selectedTime!.period.name}'
                                      : 'Select Time',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "  End Time",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      Container(
                        height: 50,
                        width: 180,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Color(0xFF573179),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: GestureDetector(
                            onTap: () async {
                              _endTime = await showTimePicker(
                                builder: (context, child) {
                                  return Theme(
                                    data: ThemeData(
                                      timePickerTheme: TimePickerThemeData(
                                        backgroundColor: Color(0xFF6A4C9C),
                                        cancelButtonStyle: ButtonStyle(
                                          backgroundColor:
                                              WidgetStatePropertyAll(
                                                Colors.black,
                                              ),
                                        ),
                                        confirmButtonStyle: ButtonStyle(
                                          backgroundColor:
                                              WidgetStatePropertyAll(
                                                Colors.black,
                                              ),
                                        ),
                                        hourMinuteTextColor: Colors.white,
                                        hourMinuteColor: Colors.black,
                                        dayPeriodTextColor: Colors.white,
                                        dayPeriodColor: Colors.black,
                                        helpTextStyle: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        entryModeIconColor: Colors.white,
                                      ),
                                      textButtonTheme: TextButtonThemeData(
                                        style: ButtonStyle(
                                          backgroundColor:
                                              WidgetStatePropertyAll<Color>(
                                                Colors.black,
                                              ),
                                          foregroundColor:
                                              WidgetStatePropertyAll<Color>(
                                                Colors.white,
                                              ),
                                          padding: WidgetStatePropertyAll(
                                            EdgeInsets.symmetric(
                                              horizontal: 20,
                                              vertical: 10,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    child: child!,
                                  );
                                },
                                context: context,
                                initialTime: TimeOfDay.now(),
                              );
                              if (_endTime != null) {
                                setState(() {});
                              }
                            },
                            child: Row(
                              children: [
                                Icon(
                                  FontAwesomeIcons.clock,
                                  color: Colors.white70,
                                  size: 22,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  _endTime != null
                                      ? '${_endTime!.hour} : ${_endTime!.minute} : ${_endTime!.period.name}'
                                      : 'Select Time',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                " Priority",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              Row(
                spacing: 6,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  priorityButton('High'),
                  priorityButton('Medium'),
                  priorityButton('Low'),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Get alert for this task',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  SizedBox(width: 100),
                  Switch(
                    value: _isremind,
                    onChanged: (val) {
                      setState(() {
                        _isremind = val;
                      });
                    },
                  ),
                ],
              ),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Color(0xFF573179),
                  minimumSize: Size(double.infinity, 60),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  if (_titleController.text.isEmpty ||
                      _descriptionController.text.isEmpty ||
                      _selectedTime == null ||
                      _endTime == null ||
                      _priority.isEmpty) {
                    showDialog(
                      context: context,
                      builder:
                          (ctx) => AlertDialog(
                            titleTextStyle: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                            ),
                            backgroundColor: Color(0xFF573179),

                            title: Text("Missing Input"),
                            content: Text(
                              "Please fill in all fields before creating the task.",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                            actions: [
                              TextButton(
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  backgroundColor: Color(0xFF573179),
                                  minimumSize: Size(100, 40),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    side: BorderSide(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                ),
                                onPressed: () => Navigator.pop(ctx),
                                child: Text(
                                  "Okay",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                    );
                  } else {
                    _addTask();
                  }
                },
                child: Text('Create Task', style: TextStyle(fontSize: 18)),
              ),
              SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
