// main.dart
import 'package:collection_mobile/screens/home_screen.dart';
import 'package:collection_mobile/screens/login_screen.dart';
import 'package:collection_mobile/screens/signup_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Card Collection',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/login',
      routes: {
        '/login': (context) =>  LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/home': (context) =>  HomeScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}