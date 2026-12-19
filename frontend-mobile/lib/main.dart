// Split from main.dart (NAZRA mobile app).
import 'package:flutter/material.dart';
import 'screens/auth/login_screen.dart';
import 'update_checker.dart';



void main() {
  runApp(const NazraApp());
}

class NazraApp extends StatelessWidget {
  const NazraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
home: Builder(
  builder: (context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkForUpdate(context);
    });
    return LoginScreen();
  },
),    );
  }
}
