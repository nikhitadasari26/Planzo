import 'package:flutter/material.dart';
import 'package:planzo_app/models/chat.dart';
import 'package:planzo_app/screens/chart%20screen/dynamic_group.dart';

class CreateGroupScreen extends StatefulWidget {
  final List<Chat> allUsers;

  const CreateGroupScreen({super.key, required this.allUsers});

  @override
  State<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends State<CreateGroupScreen> {
  List<Chat> selectedUsers = [];
  final TextEditingController groupNameController = TextEditingController();

  void toggleUserSelection(Chat user) {
    setState(() {
      if (selectedUsers.contains(user)) {
        selectedUsers.remove(user);
      } else {
        selectedUsers.add(user);
      }
    });
  }

  void createGroup() {
    final groupName = groupNameController.text.trim();

    if (groupName.isEmpty || selectedUsers.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter a group name and select members"),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (_) => DynamicGroupChatScreen(
              groupName: groupNameController.text,
              members: selectedUsers,
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Create Group"),
        backgroundColor: const Color(0xFF573179),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: groupNameController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: "Group Name",
                labelStyle: const TextStyle(color: Colors.white70),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Select Members",
                style: TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: widget.allUsers.length,
              itemBuilder: (context, index) {
                final user = widget.allUsers[index];
                final isSelected = selectedUsers.contains(user);

                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(user.profileurl ?? ''),
                  ),
                  title: Text(
                    user.name,
                    style: const TextStyle(color: Colors.white),
                  ),
                  trailing: Icon(
                    isSelected
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: isSelected ? Colors.green : Colors.white70,
                  ),
                  onTap: () => toggleUserSelection(user),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF573179),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: createGroup,
              icon: const Icon(Icons.done, color: Colors.white),
              label: const Text(
                "Create Group",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
