import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // Imports this configuration file
import 'auth_layout.dart';

void main() async {
  // 1. Ensure internal framework channels are bound before native calls
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Safely initialize Firebase with your platform configuration options
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 3. Fire up the application layout gateway
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digital Marketing Blueprint',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark, // Clean default for your navy canvas theme
      ),
      home: const AuthLayout(), // Hooks directly into your smart routing gate
    );
  }
}