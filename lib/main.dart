import 'package:flutter/material.dart';
import 'screens/home_learn_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BabyKitApp());
}

class BabyKitApp extends StatelessWidget {
  const BabyKitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Baby Kit',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFFF6B6B),
      ),
      home: const HomeLearnScreen(),
    );
  }
}
