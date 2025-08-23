import 'package:flutter/material.dart';
import 'package:planzo_app/screens/analysis_screen.dart';
import 'package:planzo_app/screens/chart%20screen/whatsapp.dart';
//import 'package:planzo_app/screens/chat_screen.dart';
import 'package:planzo_app/screens/home_screen.dart';
import 'package:planzo_app/screens/remainder_screen.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MyMainScreen extends StatefulWidget {
  const MyMainScreen({super.key});

  @override
  State<MyMainScreen> createState() => _MyMainScreenState();
}

class _MyMainScreenState extends State<MyMainScreen> {
  late List<Widget> screens;
  int selectedIndex=0;
  List<Map<String, dynamic>> items = [
    {"icon": FontAwesomeIcons.house, "label": "Home"},
    {"icon": FontAwesomeIcons.chartLine, "label": "Analysis"},
    {"icon": FontAwesomeIcons.clock, "label": "Remainder"},
    {"icon": FontAwesomeIcons.comment, "label": "Chat"},
  ];
  @override
  void initState() { 
    super.initState();
    screens=[
     HomeScreen(),
     AnalysisScreen(),
     RemainderScreen(),
     Whatsapp()
    ];
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.black,
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            bool isSelected = selectedIndex == index;
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: isSelected ?  Color(0xFF6A4C9C) : Colors.transparent,width: 2),
                  // color: isSelected ?  Color(0xFF6A4C9C) : Colors.transparent,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Icon(
                      items[index]['icon'],
                      color: Colors.white,
                    ),
                    if (isSelected) ...[
                      const SizedBox(width: 6),
                      Text(
                        items[index]['label'],
                        style: const TextStyle(fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}