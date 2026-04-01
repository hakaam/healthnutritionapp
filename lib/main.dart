import 'package:flutter/material.dart';
import 'package:healthnutritionapp/views/splash/s.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFF1F5F9),
        appBarTheme: AppBarTheme(backgroundColor: Color(0xFFF1F5F9)),
      ),
      home: SplashScreen(),
    );
  }
}


