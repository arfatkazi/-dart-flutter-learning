import 'package:flutter/material.dart';
import 'package:shop_app/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SOLE.',

      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,

        fontFamily: 'Poppins',

        scaffoldBackgroundColor: Colors.white,

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFC107),
          primary: const Color(0xFFFFC107),
          onPrimary: Colors.black,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.black,
        ),

        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: Colors.black,
          ),

          titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),

          titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),

          bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
        ),

        inputDecorationTheme: const InputDecorationThemeData(
          hintStyle: TextStyle(
            fontSize: 15,
            color: Colors.grey,
            fontWeight: FontWeight.w400,
          ),
          prefixIconColor: Colors.black54,
        ),
      ),

      home: const HomePage(),
    );
  }
}
