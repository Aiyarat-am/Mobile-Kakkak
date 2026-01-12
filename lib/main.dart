import 'package:flutter/material.dart';
// import 'package:mobile_kakkak/screens/profile_screen.dart';

// import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Demo Mobile App', home: ProfileScreen());
  }
}