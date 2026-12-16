
import 'package:flutter/material.dart';
import 'add_student_screen.dart';
import 'student_details_screen.dart';
import '../models/student.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreen();
}

class _StudentListScreen extends State<StudentListScreen> {
  static const Color primaryColor = Color(0xFF5146E5);
  static const Color secondaryColor = Color(0xFF756BF0);
  static const Color backgroundColor = Color(0xFFF5F6FA);

  List<Student> students = [
    Student(
      id: 1,
      name: "Rahul Kumar",
      phone: "9876543210",
      age: 20,
      email: "rahul@gmail.com",
      address: "Delhi",
    ),
    Student(
      id: 2,
      name: "Priya Sharma",
      phone: "9876543211",
      age: 21,
      email: "priya@gmail.com",
      address: "Noida",
    ),
  ];

  // Add Student
  Future<void> addStudent() async {
    final newStudent = await Navigator.push<Student>(
      context,
      MaterialPageRoute(
        builder: (context) => AddStudentScreen(
          studentId: students.isEmpty
              ? 1
              : students
              .map((s) => s.id)
              .reduce((a, b) => a > b ? a : b) +
              1,
        ),
      ),
    );

    if (newStudent != null && mounted) {
      setState(() {
        students.add(newStudent);
      });
    }
  }

  // Edit Student
  Future<void> editStudent(Student student) async {
    final updatedStudent = await Navigator.push<Student>(
      context,
      MaterialPageRoute(
        builder: (context) => AddStudentScreen(
          studentId: student.id,
          student: student,
        ),
      ),
    );

    if (updatedStudent != null && mounted) {
      setState(() {
        final index = students.indexWhere(
              (s) => s.id == updatedStudent.id,
        );

        if (index != -1) {
          students[index] = updatedStudent;
        }
      });
    }
  }

  // Delete Student with confirmation
  void deleteStudent(Student student) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text("Delete Student?"),
        content: Text(
          "Are you sure you want to delete ${student.name}?",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                students.removeWhere(
                      (s) => s.id == student.id,
                );
              });

              Navigator.pop(dialogContext);
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  // Edit from Student Details Screen
  Future<void> editStudentFromDetails(Student student) async {
    Navigator.pop(context);
    await editStudent(student);
  }

  // Delete from Student Details Screen
  void deleteStudentFromDetails(Student student) {
    setState(() {
      students.removeWhere((s) => s.id == student.id);
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              height: 150,
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryColor, secondaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.school,
                    color: Colors.white,
                    size: 48,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Student Management",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Manage your students easily",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.notifications_none,
                    color: Colors.white,
                    size: 30,
                  ),
                ],
              ),
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: SearchBar(
                      hintText: "Search students...",
                      leading: const Icon(Icons.search),
                      backgroundColor:
                      const WidgetStatePropertyAll(Colors.white),
                      elevation: const WidgetStatePropertyAll(0),
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(
                            color: Color(0xFFE4E5EF),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.filter_list),
                  ),
                ],
              ),
            ),

            // Student List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: students.length,
                itemBuilder: (context, index) {
                  final student = students[index];

                  return StudentCard(
                    student: student,
                    avatarColor: const Color(0xFFE1D9FF),
                    textColor: const Color(0xFF6548D8),

                    // Card Edit
                    onEdit: () {
                      editStudent(student);
                    },

                    // Card Delete
                    onDelete: () {
                      deleteStudent(student);
                    },

                    // Details Screen Edit
                    onDetailsEdit: () {
                      editStudentFromDetails(student);
                    },

                    // Details Screen Delete
                    onDetailsDelete: () {
                      deleteStudentFromDetails(student);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // Add Student Button
      floatingActionButton: FloatingActionButton(
        onPressed: addStudent,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add, size: 30),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.blueGrey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.people_alt_outlined),
            activeIcon: Icon(Icons.people),
            label: "Students",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_add_alt_1),
            label: "Add Student",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

// Student Card Widget
class StudentCard extends StatelessWidget {
  final Student student;
  final Color avatarColor;
  final Color textColor;

  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onDetailsEdit;
  final VoidCallback onDetailsDelete;

  const StudentCard({
    super.key,
    required this.student,
    required this.avatarColor,
    required this.textColor,
    required this.onEdit,
    required this.onDelete,
    required this.onDetailsEdit,
    required this.onDetailsDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => StudentDetailsScreen(
                student: student,
                onEdit: onDetailsEdit,
                onDelete: onDetailsDelete,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: 24,
                backgroundColor: avatarColor,
                child: Text(
                  student.name.isNotEmpty
                      ? student.name[0].toUpperCase()
                      : "?",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Student Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF222B45),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "ID: ${student.id}  |  Age: ${student.age}",
                      style: const TextStyle(fontSize: 13),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.email_outlined,
                          size: 15,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            student.email,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.phone_outlined,
                          size: 15,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          student.phone,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Edit Button
              IconButton(
                onPressed: onEdit,
                icon: const Icon(
                  Icons.edit,
                  color: Color(0xFF2458D3),
                ),
              ),

              // Delete Button
              IconButton(
                onPressed: onDelete,
                icon: const Icon(
                  Icons.delete_outline,
                  color: Color(0xFFE74C3C),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
