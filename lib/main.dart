// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:hive_to_do/homepage.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Hive.initFlutter();
  } catch (e) {
    print('Hive initialization error: $e');
    // Handle error appropriately
  }
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: Colors.yellow.shade800,
          onPrimary: Colors.white,
          secondary: Colors.grey.shade500,
          onSecondary: Colors.white,
        ),
      ),
      debugShowCheckedModeBanner: false,

      home: Homepage(),
    );
  }
}
