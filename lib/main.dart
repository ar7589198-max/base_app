import 'package:flutter/material.dart';
import 'pages/landing_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'High Spy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        colorSchemeSeed: const Color(0xFFFF1E3A),
        useMaterial3: true,
        fontFamily: 'monospace',
      ),
      home: const LandingPage(),
    );
  }
}
