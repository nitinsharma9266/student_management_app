import 'package:flutter/material.dart';
import 'student_list_screen.dart';
import 'add_student_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  static const Color primaryPurpleColor = Color(0xFF6548E8);
  static const Color secondaryColor = Color(0xFF8B5CF6);
  static const Color backgroundColor = Color(0xFFF7F7FC);
  static const Color primaryTextColor = Color(0xFF10152C);
  static const Color secondaryTextColor = Color(0xFF85889A);
  static const Color borderColor = Color(0xFFE9E8F1);
  static const Color cardBackgroundColor = Color(0xFFFFFFFF);
  static const Color green = Color(0xFF22C55E);
  static const Color orange = Color(0xFFF97316);
  static const Color blue = Color(0xFF3B82F6);
  static const Color pink = Color(0xFFEC4899);


  @override
  State<DashboardScreen> createState() => _DashboardScreenState();

}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DashboardScreen.backgroundColor,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: DashboardScreen.cardBackgroundColor,
        selectedItemColor: DashboardScreen.primaryPurpleColor,
        unselectedItemColor: DashboardScreen.secondaryTextColor,

        // onTap: (index) {
        //   setState(() {
        //     selectedIndex = index;
        //   });
        // },
        onTap: (index) {
          if (index == 0) {
            setState(() {
              selectedIndex = 0;
            });
          }
          else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const StudentListScreen(),
              ),
            );
          }
          else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AddStudentScreen(
                  studentId: 3,
                ),
              ),
            );
          }
          else if (index == 3) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Profile Screen will be added later'),
              ),
            );
          }
        },
        currentIndex: selectedIndex, items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups_sharp),
            label: 'Students',
          ),
        BottomNavigationBarItem(
          icon: Icon(Icons.add_box_rounded),
          label: 'Add Students',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.perm_identity_sharp),
          label: 'Profile',
        ),

        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Container(
                    height: 200,
                    width: double.infinity,
                    padding: const EdgeInsets.all(12.0),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [DashboardScreen.primaryPurpleColor, DashboardScreen.secondaryColor],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(50),
                        bottomRight: Radius.circular(50),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(
                                  Icons.menu,
                                  color: Colors.white,
                                ),
                              ),

                              IconButton(
                                onPressed: () {
                                  'Notification Icon Clicked!';
                                },
                                icon: Icon(
                                  Icons.notifications_none,
                                  size: 30,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Dashboard',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Student Management System',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Icon(
                                      Icons.school,
                                      color: Colors.white,
                                      size: 90,
                                    ),

                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Card(
                        color: Color(0xFFF0EAFE),
                        surfaceTintColor: Colors.transparent,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              Icon(
                                Icons.groups,
                                size: 38,
                                color: Color(0xFF6548E8),
                              ),
                              SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Total Students',
                                    style: TextStyle(
                                      color: Color(0xFF10152C),
                                      fontSize: 15,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                  Text(
                                    '12',
                                    style: TextStyle(
                                      color: Color(0xFF10152C),
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Card(
                        color: Color(0xFFE6F9EB),
                        surfaceTintColor: Colors.transparent,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              Icon(
                                Icons.verified,
                                size: 38,
                                color: Color(0xFF22C55E),
                              ),
                              SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Active Students',
                                    style: TextStyle(
                                      color: Color(0xFF10152C),
                                      fontSize: 15,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                  Text(
                                    '10',
                                    style: TextStyle(
                                      color: Color(0xFF10152C),
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Card(
                        color: Color(0xFFFFF0E3),
                        surfaceTintColor: Colors.transparent,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              Icon(
                                Icons.person_add_alt_1,
                                size: 38,
                                color: Color(0xFFF97316),
                              ),
                              SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'New Students',
                                    style: TextStyle(
                                      color: Color(0xFF10152C),
                                      fontSize: 15,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                  Text(
                                    '2',
                                    style: TextStyle(
                                      color: Color(0xFF10152C),
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Card(
                        color: Color(0xFFE6F1FF),
                        surfaceTintColor: Colors.transparent,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              Icon(
                                Icons.school,
                                size: 38,
                                color: Color(0xFF3B82F6),
                              ),
                              SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Male Students',
                                    style: TextStyle(
                                      color: Color(0xFF10152C),
                                      fontSize: 15,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                  Text(
                                    '7',
                                    style: TextStyle(
                                      color: Color(0xFF10152C),
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Card(
                  color: Color(0xFFFCE8F1),
                  surfaceTintColor: Colors.transparent,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        Icon(Icons.person_2_outlined, size: 38, color: Color(0xFFEC4899)),
                        SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Female Students',
                              style: TextStyle(
                                color: Color(0xFF10152C),
                                fontSize: 15,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            Text(
                              '5',
                              style: TextStyle(
                                color: Color(0xFF10152C),
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10,),
                Text(
                  'Quick Actions',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF10152C),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Card(
                        color: Color(0xFFEDE5FF),
                        surfaceTintColor: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AddStudentScreen(
                                  studentId: 3,
                                ),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                             mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(
                                  size: 36,
                                  Icons.add_circle,
                                  color: Color(0xFF6548E8),
                                ),
                                Text(
                                  "Add Students",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF10152C),
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Card(
                        color: Color(0xFFE3EEFF),
                        surfaceTintColor: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const StudentListScreen(),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(
                                  size: 36,
                                  Icons.groups,
                                  color: Color(0xFF3B82F6),
                                ),
                                Text(
                                  "View Students",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF10152C),
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Card(
                        color: Color(0xFFE4F8EA),
                        surfaceTintColor: Colors.transparent,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Icon(
                                size: 36,
                                Icons.search,
                                color: Color(0xFF22C55E),
                              ),
                              Text(
                                "Search Students",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF10152C),
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Card(
                        color: Color(0xFFFFF0E3),
                        surfaceTintColor: Colors.transparent,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Icon(
                                size: 36,
                                Icons.filter_alt_outlined,
                                color: Color(0xFFF97315),
                              ),
                              Text(
                                "Filter Students",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF10152C),
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10,),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     Text(
                //       'Recent Students',
                //       style: TextStyle(
                //         fontSize: 22,
                //         fontWeight: FontWeight.bold,
                //         color: Color(0xFF10152C),
                //       ),
                //     ),
                //     TextButton.icon(
                //         onPressed: (){},
                //         label:Text("View All >",style: TextStyle(color: Color(0xFF6548E8),),
                //     ),
                //     ),
                //   ],
                // ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Recent Students',
                      style: TextStyle(
                        color: DashboardScreen.primaryTextColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const StudentListScreen(),
                          ),
                        );
                      },
                      child: const Row(
                        children: [
                          Text(
                            'View All',
                            style: TextStyle(
                              color: DashboardScreen.primaryPurpleColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.chevron_right,
                            color: DashboardScreen.primaryPurpleColor,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Card 1: Rahul Kumar
                Card(
                  color: DashboardScreen.cardBackgroundColor,
                  surfaceTintColor: Colors.transparent,
                  elevation: 1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: DashboardScreen.borderColor, width: 1),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    leading: const CircleAvatar(
                      radius: 24,
                      backgroundColor: Color(0xFFECE8FF),
                      child: Text(
                        'R',
                        style: TextStyle(
                          color: DashboardScreen.primaryPurpleColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: const Text(
                      'Rahul Kumar',
                      style: TextStyle(
                        color: DashboardScreen.primaryTextColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: const Text(
                      'ID: 1  |  Age: 20',
                      style: TextStyle(
                        color: DashboardScreen.secondaryTextColor,
                        fontSize: 13,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: DashboardScreen.secondaryTextColor,
                    ),
                    onTap: () {
                      debugPrint('Rahul Kumar Clicked!');
                    },
                  ),
                ),

                const SizedBox(height: 10),

                // Card 2: Priya Sharma
                Card(
                  color: DashboardScreen.cardBackgroundColor,
                  surfaceTintColor: Colors.transparent,
                  elevation: 1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: DashboardScreen.borderColor, width: 1),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    leading: const CircleAvatar(
                      radius: 24,
                      backgroundColor: Color(0xFFECE8FF),
                      child: Text(
                        'P',
                        style: TextStyle(
                          color: DashboardScreen.primaryPurpleColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: const Text(
                      'Priya Sharma',
                      style: TextStyle(
                        color: DashboardScreen.primaryTextColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: const Text(
                      'ID: 2  |  Age: 21',
                      style: TextStyle(
                        color: DashboardScreen.secondaryTextColor,
                        fontSize: 13,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: DashboardScreen.secondaryTextColor,
                    ),
                    onTap: () {
                      debugPrint('Priya Sharma Clicked!');
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
