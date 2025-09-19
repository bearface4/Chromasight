import 'package:newchromasight/aware.dart';
import 'package:newchromasight/proceed.dart';
import 'package:newchromasight/type.dart';
import 'package:flutter/material.dart';
import 'dart:async';  // For Timer
import 'homeScreen.dart';  // Import HomeScreen from another file


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chromasight',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SplashScreen(),  // Start with the splash screen
      routes: {
        '/home': (context) => homeScreen(),
        '/aware': (context) => aware(),
        '/type': (context) => TypeScreen(),
        '/proceed': (context) => ProceedScreen(),// Define the route for home screen
      },
    );
  }
}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    // Set a timer for 3 seconds and then navigate to HomeScreen
    Timer(Duration(seconds: 3), () {
      Navigator.of(context).pushReplacementNamed('/home');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF17191b),  // Set the background color to #17191b
      body: SizedBox.expand(  // Ensure the image takes up the entire screen
        child: Image.asset(
          'lib/assets/baba.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
