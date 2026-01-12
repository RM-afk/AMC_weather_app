import 'package:flutter/material.dart';
import 'screens/weather_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',

      // Remove debug banner (the "DEBUG" ribbon in top-right)
      debugShowCheckedModeBanner: false,

      // Configure app theme
      theme: ThemeData(
        // Use blue color scheme
        primarySwatch: Colors.blue,
        // Enable Material Design 3 (modern design)
        useMaterial3: true,
      ),

      // Set home screen to WeatherScreen
      home: const WeatherScreen(),
    );
  }
}