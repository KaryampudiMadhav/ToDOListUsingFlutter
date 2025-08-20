import 'package:flutter/material.dart';
import 'package:single_codebase/pages/Home.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ToDOHome(),
      theme: ThemeData(primarySwatch: Colors.yellow),
    );
  }
}
