import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const HabiTrackApp());
}

class HabiTrackApp extends StatelessWidget {
  const HabiTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HabiTrack',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4CAF50)),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}
