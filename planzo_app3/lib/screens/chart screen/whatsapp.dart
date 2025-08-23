import 'package:flutter/material.dart';
import 'package:planzo_app/models/chat.dart';
import 'package:planzo_app/screens/chart%20screen/createGroup.dart';
import 'package:planzo_app/screens/chart%20screen/dynamic_group.dart';
import 'package:planzo_app/screens/chart%20screen/groupchat.dart';
import 'package:planzo_app/screens/chart%20screen/ind1.dart';

class Whatsapp extends StatefulWidget {
  const Whatsapp({super.key});

  @override
  State<Whatsapp> createState() => _WhatsappState();
}

class _WhatsappState extends State<Whatsapp> {
  TextEditingController textctrl = TextEditingController();

  String searchtext = '';
  List<Map<String, dynamic>> createdGroups = [];

  @override
  void initState() {
    super.initState();
    _addStaticPlanzoGroup();
  }

  void _addStaticPlanzoGroup() {
    createdGroups.add({
      'groupName': 'Planzo Team',
      'members': chatss.sublist(0, 3),
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredChats =
        chatss.where((chat) {
          return chat.name.toLowerCase().contains(searchtext.toLowerCase());
        }).toList();

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 230,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFF573179),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
                alignment: Alignment.topLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0, top: 30.0),
                      child: Row(
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Connect',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 30,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                TextSpan(
                                  text: ' to Learn,\n',
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 242, 241, 241),
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                TextSpan(
                                  text: '  Collaborate',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 30,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                TextSpan(
                                  text: ' to Win',
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 242, 241, 241),
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 40),
                          const CircleAvatar(
                            radius: 25,
                            backgroundImage: NetworkImage(
                              'https://tse1.mm.bing.net/th/id/OIP.QEQ-XCZpvUXBKyWS0sD7WAHaJQ?pid=Api&P=0&h=180',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(color: Colors.white),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: TextField(
                          controller: textctrl,
                          onChanged: (val) {
                            setState(() {
                              searchtext = val;
                            });
                          },
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            icon: Icon(Icons.search, color: Colors.white70),
                            border: InputBorder.none,
                            hintText: "Search chat...",
                            hintStyle: TextStyle(
                              color: Color.fromARGB(213, 255, 255, 255),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    border: Border.all(color: Color(0xFF573179), width: 3),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: ListView(
                    children: [
                      if (filteredChats.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(20),
                          child: Center(
                            child: Text(
                              "No results found...",
                              style: TextStyle(color: Colors.white70),
                            ),
                          ),
                        )
                      else
                        ...filteredChats.map((chat) {
                          return Container(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.white24),
                              borderRadius: BorderRadius.circular(12),
                              color: const Color(0xFF1E1E1E),
                            ),
                            height: 75,
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ind1(user: chat),
                                  ),
                                );
                              },
                              leading: CircleAvatar(
                                radius: 25,
                                backgroundImage:
                                    chat.profileurl != null
                                        ? NetworkImage(chat.profileurl!)
                                        : null,
                                child:
                                    chat.profileurl == null
                                        ? const Icon(Icons.person)
                                        : null,
                              ),
                              title: Text(
                                chat.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                chat.lastmsg ?? "",
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ),
                          );
                        }),
                      const Divider(color: Colors.white70),
                      const Padding(
                        padding: EdgeInsets.only(left: 16, top: 8),
                        child: Text(
                          "Group Chats",
                          style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ...createdGroups.map(
                        (group) => ListTile(
                          onTap: () {
                            if (group['groupName'] == 'Planzo Team') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (_) => GroupChatScreen(
                                        groupName: 'Planzo Team',
                                        members: [],
                                      ),
                                ),
                              );
                            } else {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (_) => DynamicGroupChatScreen(
                                        groupName: group['groupName'],
                                        members: group['members'],
                                      ),
                                ),
                              );
                            }
                          },

                          leading: const CircleAvatar(
                            backgroundColor: Colors.purple,
                            child: Icon(Icons.group, color: Colors.white),
                          ),
                          title: Text(
                            group['groupName'],
                            style: const TextStyle(color: Colors.white),
                          ),
                          subtitle: Text(
                            "Group: ${group['members'].map((e) => e.name).join(", ")}",
                            style: const TextStyle(color: Colors.white70),
                          ),

                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 80,
            right: 30,
            child: FloatingActionButton(
              //backgroundColor: const Color(0xFF573179),
              child: const Icon(Icons.group_add, color: Color(0xFF573179)),
              onPressed: () async {
                final newGroup = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CreateGroupScreen(allUsers: chatss),
                  ),
                );
                if (newGroup != null && mounted) {
                  setState(() {
                    createdGroups.add(newGroup);
                  });
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (_) => DynamicGroupChatScreen(
                            groupName: newGroup['groupName'],
                            members: newGroup['members'],
                          ),
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
