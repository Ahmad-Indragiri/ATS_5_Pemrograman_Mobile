import 'package:flutter/material.dart';
import 'login_page.dart';
import 'home_page.dart';
import 'calculator_page.dart';
import 'register_page.dart';
import 'counting.dart'; // Tambahkan import ini

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTS Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
        '/home': (context) => HomePage(),
        '/calculator': (context) => CalculatorPage(),
        '/counting': (context) => CountingPage(), // Tambahkan route ini
      },
    );
  }
}
