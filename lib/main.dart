import 'package:flutter/material.dart';
import 'package:ws_skl1/fitures/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Waroeng Skena',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: "Poppins", colorScheme: ColorScheme.light()),
      home: const SplashScreen(),
    );
  }
}
