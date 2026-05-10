import 'package:assignment4/views/employee_screen_view.dart';
import 'package:assignment4/views/grid_screen_view.dart';
import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Assignment 4",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        
      ),),),
      body: Container(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> EmployeeScreenView()));
            },style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 229, 93, 253),
            foregroundColor: Colors.white,
            elevation: 9,
            minimumSize: Size(30, 50)

            ), child: Text("Employee Details")),SizedBox(height: 12,), ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> GridScreenView()));
            },style: ElevatedButton.styleFrom(
              minimumSize: Size(40, 50),
              backgroundColor: const Color.fromARGB(255, 229, 93, 253),
              foregroundColor: Colors.white,
              elevation: 9,
            ), child: Text("Gride View"))], 
          ),
        ),
      ),
    );
  }
}