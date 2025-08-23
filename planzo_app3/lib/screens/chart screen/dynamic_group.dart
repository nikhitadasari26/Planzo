import 'package:flutter/material.dart';
import 'package:planzo_app/models/chat.dart'; // your Chat model (for users)

class DynamicGroupChatScreen extends StatefulWidget {
  final String groupName;
  final List<Chat> members;

  const DynamicGroupChatScreen({
    super.key,
    required this.groupName,
    required this.members,
  });

  @override
  State<DynamicGroupChatScreen> createState() => _DynamicGroupChatScreenState();
}

class _DynamicGroupChatScreenState extends State<DynamicGroupChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<String> _messages = [];

  void sendMessage() {
    final text = _messageController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _messages.add(text);
        _messageController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.groupName,
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.group),
            onPressed: () {
              // Optional: show members
              showDialog(
                context: context,
                builder:
                    (_) => AlertDialog(
                      title: const Text("Group Members"),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children:
                            widget.members
                                .map(
                                  (member) => ListTile(
                                    leading: CircleAvatar(),
                                    title: Text(member.name),
                                  ),
                                )
                                .toList(),
                      ),
                    ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder:
                  (_, index) => ListTile(
                    title: Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.deepPurple[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(_messages[index]),
                      ),
                    ),
                  ),
            ),
          ),
          Container(
            decoration: BoxDecoration(),

            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
                        controller: _messageController,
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
          ),
        ],
      ),
    );
  }
}
