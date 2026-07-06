import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const TrackItApp());
}

class TrackItApp extends StatelessWidget {
  const TrackItApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "TrackIt",
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),

      home: const HomeScreen(),
    );
  }
}