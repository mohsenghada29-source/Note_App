import 'package:flutter/material.dart';
import 'package:untitled3/db/sql_db.dart';
import 'package:untitled3/new_screen.dart';
import 'package:untitled3/screen/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // بياكدلي
  await SqlHelper().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
