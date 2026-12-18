
class Profile {
  String name;
  String email;
  String phone;
  String dob;
  String gender;
  String college;
  String course;
  String about;

  Profile({
    required this.name,
    required this.email,
    required this.phone,
    required this.dob,
    required this.gender,
    required this.college,
    required this.course,
    required this.about,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'dob': dob,
      'gender': gender,
      'college': college,
      'course': course,
      'about': about,
    };
  }

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      dob: json['dob'] ?? '',
      gender: json['gender'] ?? '',
      college: json['college'] ?? '',
      course: json['course'] ?? '',
      about: json['about'] ?? '',
    );
  }
}
