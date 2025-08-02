import 'package:flutter/material.dart';
import 'package:planzo_app/models/chat.dart';
import 'package:planzo_app/screens/chart%20screen/emptyfile.dart';

class ChatMessage {
  final String sender;
  final String text;

  ChatMessage({required this.sender, required this.text});
}

class ind1 extends StatefulWidget {
  final Chat user;

  ind1({super.key, required this.user});
  final Map<String, List<String>> userTasks = {
    "Sai": [],
    "Meghana": [],
    "Pravallika": [],
    "Sapanthi": [],
    "Archana": [],
  };

  final Map<String, bool> userStatus = {
    "Sai": false,
    "Meghana": false,
    "Pravallika": false,
    "Sapanthi": false,
    "Archana": false,
  };

  @override
  State<ind1> createState() => _ind1State();
}

class _ind1State extends State<ind1> {
  final TextEditingController _controller = TextEditingController();
  late List<ChatMessage> messages;

  final Map<String, List<ChatMessage>> Messages = {
    "Sai": [
      ChatMessage(sender: "Sai", text: "Hi"),
      ChatMessage(sender: "You", text: "Hello "),
      ChatMessage(sender: "Sai", text: "What to do now"),
      ChatMessage(sender: "You", text: "Is there any work??"),
    ],
    "Meghana": [
      ChatMessage(sender: "Meghana", text: "Hey there"),
      ChatMessage(sender: "You", text: "What's up?"),
      ChatMessage(sender: "Meghana", text: "how was your work going?"),
      ChatMessage(sender: "You", text: "good!!"),
    ],
    "Pravallika": [
      ChatMessage(sender: "Pravallika", text: "Good morning"),
      ChatMessage(sender: "You", text: "Morning"),
      ChatMessage(sender: "Pravallika", text: "Is everything fine??"),
      ChatMessage(sender: "You", text: "yes!! do you need any help?"),
    ],
    "Sapanthi": [
      ChatMessage(sender: "Sapanthi", text: "Good morning"),
      ChatMessage(sender: "You", text: "Morning"),
      ChatMessage(sender: "Sapanthi", text: "Are you coming today?"),
      ChatMessage(sender: "You", text: "Yes, at 5"),
    ],
    "Archana": [
      ChatMessage(sender: "Archana", text: "Good evng"),
      ChatMessage(sender: "You", text: "Good evening"),
      ChatMessage(sender: "Archana", text: "Let’s meet"),
      ChatMessage(sender: "You", text: "Sure! Where?"),
    ],
  };

  @override
  void initState() {
    super.initState();
    messages = Messages[widget.user.name] ?? [];
  }

  void sendMessage() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        messages.add(ChatMessage(sender: "You", text: text));
        _controller.clear();
      });
    }
  }

  void navigateToUserTask() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Emptyfile()),
    );

    if (result != null && result is String) {
      setState(() {
        widget.userTasks[widget.user.name]?.add(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final userTaskList = widget.userTasks[widget.user.name] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.user.name, style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF573179),
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Column(
            children: [
              if (userTaskList.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:
                        userTaskList.map((task) {
                          return Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(12),
                            margin: EdgeInsets.only(bottom: 8),
                            decoration: BoxDecoration(
                              color: Color(0xFF573179),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              "Task: $task",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          );
                        }).toList(),
                  ),
                ),
              Expanded(
                child: ListView.builder(
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    final isMe = msg.sender == "You";

                    return Align(
                      alignment:
                          isMe ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        padding: EdgeInsets.all(12),
                        margin: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color:
                              isMe ? Color(0xFF573179) : Colors.grey.shade800,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment:
                              isMe
                                  ? CrossAxisAlignment.end
                                  : CrossAxisAlignment.start,
                          children: [
                            Text(
                              msg.sender,
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.white70,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              msg.text,
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextField(
                          controller: _controller,
                          decoration: InputDecoration(
                            hintText: "Type a message...",
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFF573179),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: sendMessage,
                        icon: Icon(Icons.send, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 80,
            right: 30,
            child: FloatingActionButton(
              onPressed: navigateToUserTask,
              backgroundColor: const Color.fromARGB(255, 166, 105, 219),
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
