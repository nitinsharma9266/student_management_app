
class Student {
  int id;
  String name;
  String phone;
  int age;
  String email;
  String address;
  String gender;
  bool isActive;
  DateTime createdAt;

  Student({
    required this.id,
    required this.name,
    required this.phone,
    required this.age,
    required this.email,
    required this.address,
    required this.gender,
    required this.isActive,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Convert Django JSON response into Student object
  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: int.parse(json['id'].toString()),
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      age: int.parse(json['age'].toString()),
      email: json['email'] ?? '',
      address: json['address'] ?? '',
      gender: json['gender'] ?? 'Other',
      isActive: json['is_active'] ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
    );
  }
}
