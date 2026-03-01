import 'package:flutter/material.dart';
import 'screens/login_screen.dart'; // استيراد صفحة اللوجن

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // شيل الخط الأحمر اللي فوق
      title: 'FastAPI Flutter Auth',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // شكل حديث وجميل
      ),
      home: LoginScreen(), // أول شاشة تظهر للمستخدم
    );
  }
}