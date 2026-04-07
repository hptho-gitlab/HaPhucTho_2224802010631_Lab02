import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/', // Khai báo trang mặc định khi mở app
      routes: {
        '/': (context) => const HomeScreen(), // Đường dẫn '/' tương ứng với HomeScreen
        '/second': (context) => const SecondScreen(), // Đường dẫn '/second' tương ứng với SecondScreen
      },
    ); 
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Lệnh này dùng để đẩy người dùng sang trang mới
            Navigator.pushNamed(context, '/second'); 
          },
          child: const Text('Go to Second Screen'),
        ), 
      ), 
    ); 
  }
}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Second Screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Lệnh này dùng để "bật" trang hiện tại ra khỏi bộ nhớ, quay về trang trước đó
            Navigator.pop(context); 
          },
          child: const Text('Go Back'),
        ), 
      ), 
    ); 
  }
}