import 'package:flutter/material.dart';
import '../models/student.dart';


class SearchStudentScreen extends StatefulWidget {
  final List<Student> students;
  final Function(Student) onStudentTap;
  const SearchStudentScreen({
    super.key,
    required this.students,
    required this.onStudentTap
  });

  @override
  State<SearchStudentScreen> createState() =>
      _SearchStudentScreenState();
}
class _SearchStudentScreenState extends State<SearchStudentScreen> {

  TextEditingController searchController = TextEditingController();

  List<Student> filteredStudents = [];

  @override
  void initState() {
    super.initState();
    filteredStudents = widget.students;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void searchStudents(String query) {
    setState(() {
      filteredStudents = widget.students.where((student) {
        final name = student.name.toLowerCase();
        final email = student.email.toLowerCase();
        final phone = student.phone.toLowerCase();

        final searchQuery = query.toLowerCase().trim();

        return name.contains(searchQuery) ||
            email.contains(searchQuery) ||
            phone.contains(searchQuery);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Students"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: searchStudents,
              decoration: InputDecoration(
                hintText: "Search by name, email or phone",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: ListView.builder(
                itemCount: filteredStudents.length,
                itemBuilder: (context, index) {
                  final student = filteredStudents[index];

                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text(student.name[0].toUpperCase()),
                      ),
                      title: Text(student.name),
                      subtitle: Text(
                        "ID: ${student.id} | Age: ${student.age}",
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        widget.onStudentTap(student);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension on TextEditingController {
  void dispose() {}
}
