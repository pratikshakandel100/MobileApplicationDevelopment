import 'package:assignment4/views/dashboard_screen_view.dart';
import 'package:assignment4/views/employee_screen_view.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Dashboard());
  }
}