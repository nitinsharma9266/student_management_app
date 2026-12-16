
import 'package:flutter/material.dart';
import '../models/student.dart';

class StudentDetailsScreen extends StatelessWidget {

  final Student student;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const StudentDetailsScreen({super.key, required this.student,required this.onEdit,required this.onDelete}) ;


  static const Color primaryColor = Color(0xFF5125B5);
  static const Color purpleColor = Color(0xFF793CE0);


  // Delete Confirmation Dialog
  void showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          contentPadding: const EdgeInsets.all(24),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 35,
                backgroundColor: Colors.red.shade100,
                child: const Icon(
                  Icons.delete_outline,
                  color: Colors.red,
                  size: 35,
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                "Delete Student?",
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Are you sure you want to delete this student? "
                    "This action cannot be undone.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Cancel",
                        style: TextStyle(
                          color: primaryColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        onDelete();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Delete"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // Student Information Row
  Widget infoRow({
    required IconData icon,
    required Color iconColor,
    required Color circleColor,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 23,
            backgroundColor: circleColor,
            child: Icon(
              icon,
              color: iconColor,
              size: 25,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9FF),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),

        title: const Text(
          "Student Details",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              if (value == "edit") {
                onEdit();
              } else if (value == "delete") {
                showDeleteDialog(context);
              } else if (value == "share") {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Share feature will be added later."),
                  ),
                );
              }
            },

            itemBuilder: (context) => [
              const PopupMenuItem(
                value: "edit",
                child: Row(
                  children: [
                    Icon(Icons.edit_outlined, color: Colors.black),
                    SizedBox(width: 12),
                    Text("Edit Student"),
                  ],
                ),
              ),

              const PopupMenuItem(
                value: "delete",
                child: Row(
                  children: [
                    Icon(Icons.delete_outline, color: Colors.black),
                    SizedBox(width: 12),
                    Text("Delete Student"),
                  ],
                ),
              ),

              const PopupMenuItem(
                value: "share",
                child: Row(
                  children: [
                    Icon(Icons.share_outlined, color: Colors.black),
                    SizedBox(width: 12),
                    Text("Share Details"),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF793CE0),
              Color(0xFFB68AF4),
              Color(0xFFF0E7FF),
              Color(0xFFFAF9FF),
            ],
            stops: [0.0, 0.25, 0.48, 0.75],
          ),
        ),

        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 28),

              // Profile Avatar
              Container(
                padding: const EdgeInsets.all(5),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: const CircleAvatar(
                  radius: 65,
                  backgroundColor: Color(0xFFE7D8FF),
                  child: Icon(
                    Icons.person,
                    size: 85,
                    color: primaryColor,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Student Name
              Text(
                student.name,
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 8),

              // Student ID Card
              Card(
                elevation: 2,
                color: const Color(0xFFF0E5FF),
                margin: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 9,
                  ),
                  child: Text(
                    "Student ID: ${student.id}",
                    style: const TextStyle(
                      fontSize: 16,
                      color: primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Student Information Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Card(
                  elevation: 5,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),

                    child: Column(
                      children: [
                        infoRow(
                          icon: Icons.person_outline,
                          iconColor: Colors.deepPurple,
                          circleColor: Color(0xFFEDE4FF),
                          title: "Full Name",
                          value: student.name,
                        ),

                        const Divider(height: 1),

                        infoRow(
                          icon: Icons.email_outlined,
                          iconColor: Colors.blue,
                          circleColor: Color(0xFFE2EEFF),
                          title: "Email",
                          value: student.email,
                        ),

                        const Divider(height: 1),

                        infoRow(
                          icon: Icons.call_outlined,
                          iconColor: Colors.green,
                          circleColor: Color(0xFFE0F7EA),
                          title: "Phone",
                          value: student.phone,
                        ),

                        const Divider(height: 1),

                        infoRow(
                          icon: Icons.calendar_month_outlined,
                          iconColor: Colors.orange,
                          circleColor: Color(0xFFFFF2D5),
                          title: "Age",
                          value: "${student.age} Years",
                        ),

                        const Divider(height: 1),

                        infoRow(
                          icon: Icons.location_on_outlined,
                          iconColor: Colors.pink,
                          circleColor: Color(0xFFFFE5EF),
                          title: "Address",
                          value: student.address,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Edit and Delete Buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: onEdit ,
                        icon: const Icon(Icons.edit_outlined),
                        label: const Text("Edit"),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: primaryColor,
                          side: const BorderSide(
                            color: primaryColor,
                            width: 1.5,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          showDeleteDialog(context);
                        },
                        icon: const Icon(Icons.delete_outline),
                        label: const Text("Delete"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEF4444),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
