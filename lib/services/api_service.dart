
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/student.dart';

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  // Fetch all students from Django API
  static Future<List<Student>> getStudents() async {
    final url = Uri.parse('$baseUrl/students/');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);

        return data.map((json) => Student.fromJson(json)).toList();
      } else {
        throw Exception(
          'Failed to load students. Status: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('API Error: $e');
    }
  }
}
