import 'package:flutter/material.dart';
import 'Screen/main_screen.dart'; // <-- Ubah import ini
import 'Screen/login_screen.dart';
import 'Services/auth_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apotek App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: FutureBuilder<bool>(
        future: AuthService().isLoggedIn(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
                body: Center(child: CircularProgressIndicator()));
          }
          if (snapshot.data == true) {
            return const MainScreen(); // <-- Ganti HomeScreen() jadi MainScreen()
          } else {
            return const LoginScreen();
          }
        },
      ),
    );
  }
}
