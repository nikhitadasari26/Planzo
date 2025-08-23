import 'package:flutter/material.dart';

class Emptyfile extends StatefulWidget {
  const Emptyfile({super.key});

  @override
  State<Emptyfile> createState() => _EmptyfileState();
}

class _EmptyfileState extends State<Emptyfile> {
  final TextEditingController _taskController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Task", style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF573179),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _taskController,
              decoration: InputDecoration(
                hintText: "Enter a task or note",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                final text = _taskController.text.trim();
                if (text.isNotEmpty) {
                  Navigator.pop(
                    context,
                    text,
                  ); // Return to previous screen with data
                }
              },
              icon: Icon(Icons.save),
              label: Text("Save Task"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF573179),
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
