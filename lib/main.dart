import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'Homescreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('studyBox');
  runApp(const StudyAIApp());
}

class StudyAIApp extends StatelessWidget {
  const StudyAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Study App',
      theme: ThemeData(useMaterial3: true, primarySwatch: Colors.indigo),
      home: const HomeScreen(),
    );
  }
}
