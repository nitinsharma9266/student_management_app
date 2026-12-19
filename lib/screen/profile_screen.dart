
import 'package:flutter/material.dart';

import '../models/profile.dart';
import 'edit_profile_screen.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static const Color primaryColor = Color(0xFF5125B5);
  static const Color purpleColor = Color(0xFF793CE0);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Profile profile;

  @override
  void initState() {
    super.initState();

    profile = Profile(
      name: "Nitin Sharma",
      email: "nitinsharma@gmail.com",
      phone: "9266149607",
      dob: "15 Jun 2008",
      gender: "Male",
      college: "Delhi Institute of Engineering Technology College, Meerut",
      course: "B.Tech (CSE)",
      about: "Flutter Developer",
    );

    loadProfile();
  }

  Future<void> openEditProfile() async {
    final Profile? updatedProfile = await Navigator.push<Profile>(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(profile: profile),
      ),
    );

    if (updatedProfile != null) {
      setState(() {
        profile = updatedProfile;
      });

      await saveProfile();
    }
  }

  Future<void> saveProfile() async {
    final prefs = await SharedPreferences.getInstance();

    final String profileJson = jsonEncode(profile.toJson());

    await prefs.setString('user_profile', profileJson);
  }

  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();

    final String? savedData = prefs.getString('user_profile');

    if (savedData != null) {
      final Map<String, dynamic> jsonData = jsonDecode(savedData);

      setState(() {
        profile = Profile.fromJson(jsonData);
      });
    } else {
      await saveProfile();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF793CE0),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        title: const Text("My Profile"),
      ),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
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
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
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
                      color: ProfileScreen.primaryColor,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // Student Name
                Text(
                  profile.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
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
                  child: const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 9,
                    ),
                    child: Text(
                      "Student",
                      style: TextStyle(
                        fontSize: 16,
                        color: ProfileScreen.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                Card(
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.white,
                              child: Icon(Icons.perm_identity),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                "Personal Information",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurpleAccent,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.person_outline,
                              size: 26,
                              color: Color(0xFF45405A),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              "Full Name",
                              style: TextStyle(
                                fontSize: 17,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                profile.name,
                                textAlign: TextAlign.end,
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 17,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const Divider(height: 15, thickness: 1, color: Colors.grey),

                        const SizedBox(height: 15),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.email_outlined,
                              size: 26,
                              color: Color(0xFF45405A),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              "Email",
                              style: TextStyle(
                                fontSize: 17,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                profile.email,
                                textAlign: TextAlign.end,
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 17,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const Divider(height: 15, thickness: 1, color: Colors.grey),

                        const SizedBox(height: 15),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.phone,
                              size: 26,
                              color: Color(0xFF45405A),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              "Phone",
                              style: TextStyle(
                                fontSize: 17,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                profile.phone,
                                textAlign: TextAlign.end,
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 17,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const Divider(height: 15, thickness: 1, color: Colors.grey),

                        const SizedBox(height: 15),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.date_range,
                              size: 26,
                              color: Color(0xFF45405A),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              "Date of Birth",
                              style: TextStyle(
                                fontSize: 17,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                profile.dob,
                                textAlign: TextAlign.end,
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 17,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const Divider(height: 15, thickness: 1, color: Colors.grey),

                        const SizedBox(height: 15),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.male,
                              size: 26,
                              color: Color(0xFF45405A),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              "Gender",
                              style: TextStyle(
                                fontSize: 17,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                profile.gender,
                                textAlign: TextAlign.end,
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 17,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const Divider(height: 15, thickness: 1, color: Colors.grey),

                        const SizedBox(height: 15),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.account_balance,
                              size: 26,
                              color: Color(0xFF6548E8),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              "College",
                              style: TextStyle(
                                fontSize: 17,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                profile.college,
                                textAlign: TextAlign.end,
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 17,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const Divider(height: 15, thickness: 1, color: Colors.grey),

                        const SizedBox(height: 15),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.menu_book,
                              size: 26,
                              color: Color(0xFF45405A),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              "Course / Branch",
                              style: TextStyle(
                                fontSize: 17,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                profile.course,
                                textAlign: TextAlign.end,
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 17,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const Divider(height: 15, thickness: 1, color: Colors.grey),

                        const SizedBox(height: 15),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.info_outline,
                              size: 26,
                              color: Color(0xFF6548E8),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              "About",
                              style: TextStyle(
                                fontSize: 17,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                profile.about,
                                textAlign: TextAlign.end,
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 17,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        label: const Text(
                          "Edit Profile",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: ProfileScreen.primaryColor,
                          side: const BorderSide(
                            color: ProfileScreen.primaryColor,
                            width: 1.5,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onPressed: openEditProfile,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                Row(
                  children: [
                    // About App Card
                    Expanded(
                      child: Card(
                        elevation: 3,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(22),
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("About App")),
                            );
                          },
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 20,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  size: 30,
                                  color: Color(0xFF6548E8),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    "About App",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right,
                                  color: Colors.black54,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // Privacy & Data Card
                    Expanded(
                      child: Card(
                        elevation: 3,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(22),
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Privacy & Data")),
                            );
                          },
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 20,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.verified_user_outlined,
                                  size: 30,
                                  color: Color(0xFF6548E8),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    "Privacy & Data",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right,
                                  color: Colors.black54,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
