import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:planzo_app/models/taskinput.dart';
import 'package:planzo_app/screens/main_screen.dart';
import 'package:planzo_app/screens/screens2/splash_screen.dart';
import 'models/task_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter(); 
  Hive.registerAdapter(TaskAdapter());
  await Hive.openBox<Task>('tasks');
  final taskBox = Hive.box<Task>('tasks');
  //await taskBox.clear(); 
  if (taskBox.isEmpty) {
    await addSampleTasks();
  }
  runApp(MyApp());
  // runApp(
  //   DevicePreview(
  //     //enabled: !kReleaseMode,
  //     builder: (context) => const MyApp(),
  //   ),
  // );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Planzo',
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,   
      home:SplashScreen(),
    );
  }
}
