import 'dart:async';
import 'package:flutter/material.dart';
import 'package:planzo_app/models/task_model.dart';

class TimerScreen extends StatefulWidget {
 final Task task;
  const TimerScreen({super.key,required this.task});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  int totalSeconds = 0;
  String formattedTime = '00\n00\n00';
  String? completedTimeRowStr;
  Timer? timer;
  bool isRunning = false;
  String formatTime(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;
    return '${hours.toString().padLeft(2, '0')}\n'
        '${minutes.toString().padLeft(2, '0')}\n'
        '${secs.toString().padLeft(2, '0')}';
  }
  String formatTimeRow(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;
    return '${hours.toString().padLeft(2, '0')} : '
        '${minutes.toString().padLeft(2, '0')} : '
        '${secs.toString().padLeft(2, '0')}';
  }
  void toggleTimer() {
    isRunning ? pauseTimer() : startTimer();
  }
  void startTimer() {
    setState(() => isRunning = true);
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        totalSeconds++;
        formattedTime = formatTime(totalSeconds);
      });
    });
  }
  void pauseTimer() {
    timer?.cancel();
    setState(() => isRunning = false);
  }
  void completeTimer() {
    timer?.cancel();
    final horizontal = formatTimeRow(totalSeconds);
    setState(() {
      isRunning = false;
      completedTimeRowStr = horizontal;
      totalSeconds = 0;
      formattedTime = '00\n00\n00';
    });
  }
  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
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
                child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
              ),
            ),
          ),
          centerTitle: true,
          title: const Text('⏱Timer', style: TextStyle(fontSize: 26)),
          backgroundColor: const Color(0xFF573179),
          foregroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(48)),
          ),
          elevation: 0,
        ),
      ),
      backgroundColor: Colors.black,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 70),
          Center(
            child: Text(
              formattedTime,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 150,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 0.9,
                letterSpacing: 7,
              ),
            ),
          ),
          const SizedBox(height: 30),
          const SizedBox(height: 60),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TimerButton(
                label: isRunning ? 'Pause' : 'Start',
                onPressed: toggleTimer,
                icon: isRunning ? Icons.pause : Icons.play_arrow,
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: () async {
                  if (totalSeconds >= 60) {
                    completeTimer();
                    widget.task.isCompleted = true;
                    widget.task.completetime = completedTimeRowStr;
                    await widget.task.save();
                    Navigator.pop(context);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("⏳ Wait at least 1 minute before completing."),
                        backgroundColor: Color(0xFF573179),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(90, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                    side: const BorderSide(color: Color(0xFF573179), width: 4),
                  ),
                  backgroundColor: Colors.black,
                ),
                child: const Row(
                  children: [
                    Icon(Icons.check, size: 20, color: Colors.white),
                    SizedBox(width: 5),
                    Text(
                      "Complete",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
class TimerButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final IconData icon;
  const TimerButton({
    required this.label,
    required this.onPressed,
    required this.icon,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 32),
      label: Text(
        label,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFF573179), width: 4),
        ),
      ),
    );
  }
}







