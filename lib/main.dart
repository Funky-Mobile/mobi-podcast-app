import 'package:flutter/material.dart';
import 'package:mobi_podcast/features/mobi_app/mobi_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: "Urbanist",
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const MobiApp(),
    );
  }
}
