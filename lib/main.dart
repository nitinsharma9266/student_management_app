import 'package:flutter/material.dart';
// import 'screen/student_list_screen.dart';
// import 'screen/add_student_screen.dart';
import 'screen/dashboard_screen.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Student Management",

      home: Scaffold(
        // body:StudentListScreen(),
        body: DashboardScreen(),
      ),
    );
  }
}


