// import 'package:flutter/material.dart';
//
// class StudentListScreen extends StatelessWidget{
//   const StudentListScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         scrollDirection: Axis.vertical,
//         child: SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(12.0),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.all(20.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         Icon(
//                           Icons.school,
//                           size: 50,
//                         ),
//                         SizedBox(width: 5,),
//                         Column(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             Text(
//                               "Student Management",
//                               style: TextStyle(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             SizedBox(height: 10,),
//
//                             Text(
//                               "Manage your study easily",
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.normal,
//                                 color: Colors.black,
//                               ),
//                             ),
//                           ],
//                         ),
//                         Expanded(
//                           flex:   1,
//                           child: Icon(
//                             Icons.notifications_none,
//                             size: 40,
//                             color: Colors.black,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(height: 20,),
//                   Padding(
//                     padding: const EdgeInsets.all(20.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         SearchBar(
//                           hintText: "Search Students...",
//                         ),
//
//                         Expanded(
//                           child: Icon(
//                             Icons.filter_alt_outlined,
//                             size: 20,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(height: 20,),
//                   Card(
//                     elevation: 5,
//                     child:Row(
//                       children: [
//                         Icon(
//                           Icons.person,
//                         ),
//                         SizedBox(width: 5,),
//                         Column(
//                           children: [
//                             Row(
//                               children: [
//                                 Text(
//                                   "Rohit Kumar",
//                                   style: TextStyle(
//                                     fontSize: 20,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 Text(
//                                   "ID : 4   |  Age :23"
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 Icon(
//                                   Icons.email_outlined,
//                                 ),
//                                 SizedBox(width: 3,),
//
//                                 Text(
//                                   "rohit@gmail.com",
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             )
//         ),
//       ),
//     );
//   }
// }
//
//


import 'package:flutter/material.dart';

class StudentListScreen extends StatelessWidget {
  const StudentListScreen({super.key});

  static const Color primaryColor = Color(0xFF5146E5);
  static const Color secondaryColor = Color(0xFF756BF0);
  static const Color backgroundColor = Color(0xFFF5F6FA);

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
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: const [
                  StudentCard(
                    name: "Rohit Kumar",
                    id: 4,
                    age: 23,
                    email: "rohit4@gmail.com",
                    phone: "9012345678",
                    avatarColor: Color(0xFFE1D9FF),
                    textColor: Color(0xFF6548D8),
                  ),
                  StudentCard(
                    name: "Priya Sharma",
                    id: 5,
                    age: 21,
                    email: "priya5@gmail.com",
                    phone: "9012345679",
                    avatarColor: Color(0xFFFBD7EB),
                    textColor: Color(0xFFD62980),
                  ),
                  StudentCard(
                    name: "Aman Verma",
                    id: 6,
                    age: 22,
                    email: "aman6@gmail.com",
                    phone: "9012345680",
                    avatarColor: Color(0xFFD5EAFE),
                    textColor: Color(0xFF1768B5),
                  ),
                  StudentCard(
                    name: "Neha Singh",
                    id: 7,
                    age: 20,
                    email: "neha7@gmail.com",
                    phone: "9012345681",
                    avatarColor: Color(0xFFD0F3E8),
                    textColor: Color(0xFF15966D),
                  ),
                  StudentCard(
                    name: "Rahul Gupta",
                    id: 8,
                    age: 24,
                    email: "rahul8@gmail.com",
                    phone: "9012345682",
                    avatarColor: Color(0xFFFFE0C8),
                    textColor: Color(0xFFB95616),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // Add Student Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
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
  final String name;
  final int id;
  final int age;
  final String email;
  final String phone;
  final Color avatarColor;
  final Color textColor;

  const StudentCard({
    super.key,
    required this.name,
    required this.id,
    required this.age,
    required this.email,
    required this.phone,
    required this.avatarColor,
    required this.textColor,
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
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Avatar
            CircleAvatar(
              radius: 24,
              backgroundColor: avatarColor,
              child: Text(
                name[0],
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
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF222B45),
                    ),
                  ),
                  const SizedBox(height: 4),

                  Text(
                    "ID: $id  |  Age: $age",
                    style: const TextStyle(fontSize: 13),
                  ),

                  const SizedBox(height: 5),

                  Row(
                    children: [
                      const Icon(Icons.email_outlined, size: 15),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          email,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Row(
                    children: [
                      const Icon(Icons.phone_outlined, size: 15),
                      const SizedBox(width: 4),
                      Text(
                        phone,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Edit Button
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.edit,
                color: Color(0xFF2458D3),
              ),
            ),

            // Delete Button
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.delete_outline,
                color: Color(0xFFE74C3C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

