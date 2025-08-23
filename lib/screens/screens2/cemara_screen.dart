import 'package:flutter/material.dart';
class MyCemara extends StatefulWidget {
  const MyCemara({super.key});

  @override
  State<MyCemara> createState() => _MyCemaraState();
}

class _MyCemaraState extends State<MyCemara> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.black,
      appBar:  PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: const Color(0xFF573179),
          centerTitle: true,
          title: const Text(
            'Notifications',
            style: TextStyle(color: Colors.white, fontSize: 26),
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(46)),
          ),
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
                child: const Icon(Icons.arrow_back, size: 20),
              ),
            ),
          ),
        ),
      ),
      body: Center(
        child: Column(crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 12,
          children: [
            Text('No phots uploaded',style: TextStyle(color: Colors.white,fontSize: 20),),
            TextButton(style: ButtonStyle(
              backgroundColor:WidgetStatePropertyAll(Color(0xFF573179)),
            ),onPressed: (){
            }, child: Text('Upload',style: TextStyle(color: Colors.white,fontSize: 16),))
          ],
        ),
      ),
    );
  }
}