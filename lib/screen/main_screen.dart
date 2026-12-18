import 'package:flutter/material.dart';
import '../models/student.dart';
import 'dashboard_screen.dart';
import 'student_list_screen.dart';
import 'add_student_screen.dart';
import 'student_details_screen.dart';
import 'search_student_screen.dart';
import '../services/api_service.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  // List<Student> students = [
  //   Student(
  //     id: 1,
  //     name: "Rahul Kumar",
  //     phone: "9876543210",
  //     age: 20,
  //     email: "rahul@gmail.com",
  //     address: "Delhi",
  //     gender: "Male",
  //     isActive: true,
  //   ),
  //   Student(
  //     id: 2,
  //     name: "Priya Sharma",
  //     phone: "9876543211",
  //     age: 21,
  //     email: "priya@gmail.com",
  //     address: "Noida",
  //     gender: "Female",
  //     isActive: true,
  //   ),
  // ];

  List<Student> students = [];

  @override
  void initState() {
    super.initState();
    fetchStudents();
  }

  Future<void> fetchStudents() async {
    try {
      final data = await ApiService.getStudents();

      if (!mounted) return;

      setState(() {
        students = data;
      });

      debugPrint('Students loaded: ${students.length}');
    } catch (e) {
      debugPrint('Error fetching students: $e');
    }
  }

  Future<void> addStudent() async {
    int nextId = students.isEmpty ? 1 : students.map((s) => s.id).reduce((a, b) => a > b ? a : b) + 1;

    final Student? newStudent = await Navigator.push<Student>(
      context,
      MaterialPageRoute(
        builder: (context) => AddStudentScreen(studentId: nextId),
      ),
    );

    if (newStudent != null) {
      setState(() {
        students.add(newStudent);
      });
    }
  }

  Future<void> editStudent(Student student) async {
    final Student? updatedStudent = await Navigator.push<Student>(
      context,
      MaterialPageRoute(
        builder: (context) => AddStudentScreen(
          studentId: student.id,
          student: student,
        ),
      ),
    );

    if (updatedStudent != null) {
      setState(() {
        final index = students.indexWhere((s) => s.id == student.id);

        if (index != -1) {
          students[index] = updatedStudent;
        }
      });
    }
  }

  void deleteStudent(Student student) {
    setState(() {
      students.removeWhere((s) => s.id == student.id);
    });
  }

  void openStudentList() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StudentListScreen(
          students: students,
          onAddStudent: addStudent,
          onEditStudent: editStudent,
          onDeleteStudent: deleteStudent,
        ),
      ),
    );
  }

  void openStudentDetails(Student student) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StudentDetailsScreen(
          student: student,
          onEdit: () => editStudent(student),
          onDelete: () => deleteStudent(student),
        ),
      ),
    );
  }

  void openSearchScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SearchStudentScreen(
          students: students,
          onStudentTap: openStudentDetails,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Management"),
        actions: [
          IconButton(
            onPressed: openStudentList,
            icon: const Icon(Icons.list),
          ),
          IconButton(
            onPressed: openSearchScreen,
            icon: const Icon(Icons.search),
          ),
        ],
      ),

      body: DashboardScreen(
        students: students,
        onOpenStudents: openStudentList,
        onAddStudent: addStudent,
        onStudentTap: openStudentDetails,
        onSearchStudents: openSearchScreen,
      ),
    );
  }


}
