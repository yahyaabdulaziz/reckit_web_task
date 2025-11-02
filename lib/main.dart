import 'package:flutter/material.dart';
import 'package:reckit_web_task/presentation/home_screen/view/home_screen_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.normal),
          bodyMedium: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.normal),
        ),
      ),
      title: 'Flutter Task',
      home: const HomeScreenView(),
    );
  }
}
