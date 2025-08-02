import 'package:flutter/material.dart';
import 'package:planzo_app/models/chat.dart';
import 'package:planzo_app/screens/chart%20screen/createGroup.dart';

class GroupChatScreen extends StatefulWidget {
  final String groupName;
  final List<Chat> members;

  const GroupChatScreen({
    super.key,
    required this.groupName,
    required this.members,
  });
  @override
  State<GroupChatScreen> createState() => _GroupChatScreenState();
}

class _GroupChatScreenState extends State<GroupChatScreen> {
  final TextEditingController _controller = TextEditingController();

  final List<Map<String, String>> messages = [
    {'name': 'Nikhita', 'text': 'Hii'},
    {'name': 'Meghana', 'text': "What's today's plan?"},
    {
      'name': 'Pravallika',
      'text': "Let's complete our project.\nLet's split it like this...",
    },
    {'name': 'Nikhita', 'text': 'Sure! I’ll work on the UI part'},
    {'name': 'Meghana', 'text': 'I can handle the backend'},
    {
      'name': 'Pravallika',
      'text': 'Perfect! I’ll integrate everything and test it',
    },
    {'name': 'Meghana', 'text': 'Let’s try to finish it by tonight'},
    {'name': 'Nikhita', 'text': 'Yes, we can do it!'},
    {'name': 'Pravallika', 'text': 'Go team!'},
  ];

  void sendMessage() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        messages.add({'name': 'Nikhita', 'text': text});
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF573179),
        title: const Text("Planzo team", style: TextStyle(color: Colors.white)),
      ),
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Group Members: Nikhita, Meghana, Pravallika",
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    final sender = message['name']!;
                    final text = message['text']!;

                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: Colors.white,
                            child: Text(
                              sender[0],
                              style: const TextStyle(color: Colors.black),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF573179),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    sender,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    text,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 19,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 20,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextField(
                          controller: _controller,
                          decoration: const InputDecoration(
                            hintText: "Type a message...",
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      decoration: const BoxDecoration(
                        color: Color(0xFF573179),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: sendMessage,
                        icon: const Icon(Icons.send, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Floating Button (optional — link to CreateGroupScreen)
          Positioned(
            bottom: 80,
            right: 30,
            child: FloatingActionButton(
              onPressed: () {
                // Just opens CreateGroupScreen for testing, doesn't connect
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CreateGroupScreen(allUsers: chatss),
                  ),
                );
              },
              backgroundColor: const Color.fromARGB(255, 166, 105, 219),
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
