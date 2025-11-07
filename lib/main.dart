import 'package:flutter/material.dart';
import 'splash_screen.dart'; // pastikan file ini ada
import 'package:skillpas_mel/auth/login.dart'; // pastikan file login_page.dart juga ada

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MarketPlace',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      // Halaman pertama yang ditampilkan
      home: const SplashScreen(),
    );
  }
}
