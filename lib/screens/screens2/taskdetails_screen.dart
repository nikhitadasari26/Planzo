import 'package:flutter/material.dart';
import 'package:planzo_app/models/task_model.dart';
import 'package:planzo_app/screens/home_screen.dart';
//import 'package:planzo/main.dart';
import 'package:planzo_app/screens/screens2/timer_screen.dart';

class Taskdetails extends StatefulWidget {
  final Task task;
  const Taskdetails({super.key, required this.task});

  @override
  State<Taskdetails> createState() => _TaskdetailsState();
}

class _TaskdetailsState extends State<Taskdetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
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
                child: Icon(Icons.arrow_back, color: Colors.white, size: 20),
              ),
            ),
          ),
          centerTitle: true,
          title: Text('Task Details', style: TextStyle(fontSize: 26)),
          backgroundColor: Color(0xFF573179),
          foregroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(48)),
          ),
          elevation: 0,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              children: [
                Container(
                  height: 300,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xFF573179),
                    borderRadius: BorderRadius.only(
                      bottomLeft: (Radius.circular(400)),
                    ),
                  ),
                ),
                Center(
                  child: Column(
                    spacing: 12,
                    children: [
                      SizedBox(height: 66),
                      Center(
                        child: Text(
                          widget.task.title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 350,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: Color(0xFF573179),
                              width: 3,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 12,
                                children: [
                                  Center(
                                    child: Row(
                                      // mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Start Date:  ",
                                          style: TextStyle(
                                            color: Color(0xFF573179),
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          widget.task.date.toString(),
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Center(
                                    child: Row(
                                      // mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "End Date:  ",
                                          style: TextStyle(
                                            color: Color(0xFF573179),
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          widget.task.enddate.toString(),
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    // mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Time:  ",
                                        style: TextStyle(
                                          color: Color(0xFF573179),
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        widget.task.time.toString(),
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    //mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Priority of your task:  ",
                                        style: TextStyle(
                                          color: Color(0xFF573179),
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        widget.task.priority,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Description:",
                                        style: TextStyle(
                                          color: Color(0xFF573179),
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 6),
                                      Text(
                                        widget.task.description,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                        ),
                                        softWrap: true,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TimerScreen(task: widget.task),
                    ),
                  );
                },

                style: ElevatedButton.styleFrom(
                  minimumSize: Size(90, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                    side: BorderSide(color: Color(0xFF573179), width: 4),
                  ),
                  backgroundColor: Colors.black,
                ),
                child: Text(
                  "Start",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
              SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  final titleController = TextEditingController(
                    text: widget.task.title,
                  );
                  final descriptionController = TextEditingController(
                    text: widget.task.description,
                  );
                  final dateController = TextEditingController(
                    text: widget.task.date,
                  );
                  final timeController = TextEditingController(
                    text: widget.task.time,
                  );

                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(backgroundColor: Color(0xFF573179),
                        title: const Text("Update Task",style: TextStyle(color: Colors.white),),
                        content: SingleChildScrollView(
                          child: Column(
                            children: [
                              TextField(
                                controller: titleController,
                                style: TextStyle(color: Colors.white),
                                decoration: const InputDecoration(
                                  labelText: "Title",
                                  labelStyle: TextStyle(color: Colors.white),
                                ),
                              ),
                              TextField(
                                controller: descriptionController,
                               style: TextStyle(color: Colors.white),
                                decoration: const InputDecoration(
                                  labelText: "Description",
                                  labelStyle: TextStyle(color: Colors.white),
                                ),
                              ),
                              TextField(
                                controller: dateController,
                                style: TextStyle(color: Colors.white),
                                decoration: const InputDecoration(
                                  labelText: "Title",
                                  labelStyle: TextStyle(color: Colors.white),
                                ),
                              ),
                              TextField(
                                controller: timeController,
                               style: TextStyle(color: Colors.white),
                                decoration: const InputDecoration(
                                  labelText: "Title",
                                  labelStyle: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed:
                                () => Navigator.of(context).pop(),
                            child: const Text("Cancel",style: TextStyle(color: Colors.white),),
                          ),
                          ElevatedButton(
                            onPressed: () async {
                              widget.task.title = titleController.text;
                              widget.task.description =
                                  descriptionController.text;
                              widget.task.date = dateController.text;
                              widget.task.time = timeController.text;
                              await widget.task.save();

                              Navigator.of(context).pop(); 

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(backgroundColor: Color(0xFF573179),
                                  content: Text("Task updated successfully"),
                                ),
                              );
                            },
                            child: const Text("Save"),
                          ),
                        ],
                      );
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(90, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                    side: const BorderSide(color: Color(0xFF573179), width: 4),
                  ),
                  backgroundColor: Colors.black,
                ),
                child: const Text(
                  "Update",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),

              SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  widget.task.delete();
                  Navigator.pop(context);
                  // if (mounted) {
                  //   // Navigator.pushReplacement(
                  //   //   context,
                  //   //   MaterialPageRoute(builder: (context) => HomeScreen()),
                  //   // );
                  // }
                },

                style: ElevatedButton.styleFrom(
                  minimumSize: Size(90, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                    side: BorderSide(color: Color(0xFF573179), width: 4),
                  ),
                  backgroundColor: Colors.black,
                ),
                child: Text(
                  "Delete",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 20),
        ],
      ),
    );
  }
}
