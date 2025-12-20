import 'package:flutter/material.dart';
import 'login_page.dart';
import 'level_page.dart';
import 'stats_page.dart';
import 'study_data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StudyData.loadData();
  await StudyData.checkWeeklyReset();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/level': (context) => const LevelPage(),
        '/stats': (context) => const StatsPage(),
      },
      home: const LoginPage(),  // 변경
    );
  }
}