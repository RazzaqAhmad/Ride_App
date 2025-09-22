import 'package:flutter/material.dart';
import 'package:rider_application/MyScreens/allwidgetsfile.dart';
import 'package:rider_application/MyScreens/home_screen.dart';
import 'package:rider_application/MyScreens/login_screen.dart';
import 'package:rider_application/MyScreens/quiz1_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: LoginScreen(),
    );
  }
}
