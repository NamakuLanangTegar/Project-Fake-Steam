import 'package:dummy_game/views/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const FakeSteamApp());
}

class FakeSteamApp extends StatelessWidget {
  const FakeSteamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fake Steam Deluxe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Color.fromARGB(255, 51, 77, 133),
        appBarTheme: AppBarTheme(backgroundColor: Color.fromARGB(255, 51, 77, 133), elevation: 0),
        useMaterial3: false,
        colorScheme: ColorScheme.dark(primary: Colors.lightBlueAccent),
      ),
      home: const SplashScreen(),
    );
  }
}
