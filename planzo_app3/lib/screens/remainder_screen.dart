import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class RemainderScreen extends StatefulWidget {
  const RemainderScreen({super.key});

  @override
  State<RemainderScreen> createState() => _RemainderScreenState();
}

class _RemainderScreenState extends State<RemainderScreen> {
  List<AlarmItem> alarms = [
    AlarmItem(time: TimeOfDay(hour: 6, minute: 15), isActive: true, vibrate: true),
    AlarmItem(time: TimeOfDay(hour: 6, minute: 30), isActive: true, vibrate: false),
    AlarmItem(time: TimeOfDay(hour: 7, minute: 25), isActive: true, vibrate: true),
    AlarmItem(time: TimeOfDay(hour: 8, minute: 16), isActive: false, vibrate: true),
  ];

  void _toggleAlarm(int index, bool value) {
    setState(() {
      alarms[index].isActive = value;
    });
  }

  void _toggleVibrate(int index, bool value) {
    setState(() {
      alarms[index].vibrate = value;
    });
  }

  void _deleteAlarm(int index) {
    setState(() {
      alarms.removeAt(index);
    });
  }

  void _toggleVisibility(int index) {
    setState(() {
      alarms[index].showActions = !alarms[index].showActions;
    });
  }

  Future<void> _editTime(int index) async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: alarms[index].time,
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          timePickerTheme: const TimePickerThemeData(
            backgroundColor: Color(0xFF6A4C9C),
            hourMinuteColor: Colors.black,
            hourMinuteTextColor: Colors.white,
            dayPeriodColor: Colors.black,
            dayPeriodTextColor: Colors.white,
            helpTextStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            entryModeIconColor: Colors.white,
            cancelButtonStyle: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.black)),
            confirmButtonStyle: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.black)),
          ),
        ),
        child: child!,
      ),
    );
    if (pickedTime != null) {
      setState(() {
        alarms[index].time = pickedTime;
      });
    }
  }
  Future<void> _selectDate(int index) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: alarms[index].selectedDate ?? DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          primaryColor: const Color(0xFF8969B7), dialogTheme: DialogThemeData(backgroundColor: const Color(0xFF573179)),
        ),
        child: child!,
      ),
    );
    if (pickedDate != null) {
      setState(() {
        alarms[index].selectedDate = pickedDate;
      });
    }
  }
  Future<void> _addNewTime() async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          timePickerTheme: const TimePickerThemeData(
            backgroundColor: Color(0xFF6A4C9C),
            hourMinuteColor: Colors.black,
            hourMinuteTextColor: Colors.white,
            dayPeriodColor: Colors.black,
            dayPeriodTextColor: Colors.white,
            helpTextStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            entryModeIconColor: Colors.white,
            cancelButtonStyle: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.black)),
            confirmButtonStyle: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.black)),
          ),
        ),
        child: child!,
      ),
    );
    if (pickedTime != null) {
      setState(() {
        alarms.add(AlarmItem(time: pickedTime, isActive: true, vibrate: false));
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Alarm', style: TextStyle(fontSize: 26, color: Colors.white)),
        backgroundColor: const Color(0xFF573179),
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(48)),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: alarms.length,
        itemBuilder: (context, index) {
          final alarm = alarms[index];
          return GestureDetector(
            onTap: () => _toggleVisibility(index),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF573179), width: 3),
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(2, 2)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${alarm.time.format(context)}'
                        '${alarm.selectedDate != null ? " • ${DateFormat('EEE, dd MMM').format(alarm.selectedDate!)}" : ""}',
                        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                      Switch(
                        value: alarm.isActive,
                        onChanged: (value) => _toggleAlarm(index, value),
                        activeColor: const Color(0xFF8969B7),
                      ),
                    ],
                  ),
                  if (alarm.showActions) ...[
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.vibration, color: Colors.white),
                            SizedBox(width: 8),
                            Text('Vibrate', style: TextStyle(color: Colors.white)),
                          ],
                        ),
                        Checkbox(
                          value: alarm.vibrate,
                          onChanged: (value) => _toggleVibrate(index, value!),
                          checkColor: Colors.white,
                          activeColor: const Color(0xFF8969B7),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          side: const BorderSide(color: Colors.white, width: 3),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () => _deleteAlarm(index),
                      child: const Row(
                        children: [
                          Icon(Icons.delete, color: Colors.white),
                          SizedBox(width: 8),
                          Text('Delete', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () => _editTime(index),
                      child: const Row(
                        children: [
                          Icon(Icons.edit, color: Colors.white),
                          SizedBox(width: 8),
                          Text('Edit Time', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () => _selectDate(index),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today, color: Colors.white),
                          const SizedBox(width: 8),
                          Text(
                            alarm.selectedDate != null
                              ? 'Date: ${DateFormat('EEE, dd MMM').format(alarm.selectedDate!)}'
                              : 'Select Date',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewTime,
        backgroundColor: const Color(0xFF8969B7),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class AlarmItem {
  TimeOfDay time;
  bool isActive;
  bool vibrate;
  bool showActions;
  DateTime? selectedDate;

  AlarmItem({
    required this.time,
    required this.isActive,
    required this.vibrate,
    this.showActions = false,
    this.selectedDate,
  });
}


