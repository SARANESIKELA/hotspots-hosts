import 'package:flutter/material.dart';
import 'package:hotspot_hosts/views/experience_answer/view/experience_answer_screen.dart';
import 'package:hotspot_hosts/views/experience_selection/view/experience_selection_screen.dart';
import 'package:hotspot_hosts/views/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Experience Selector',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => SplashScreen(),
        '/': (_) => ExperienceSelectionScreen(),
        '/next': (_) => ExperienceAnswerScreen(),
      },
    );
  }
}
