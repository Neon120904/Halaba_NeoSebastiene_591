
import 'package:modelhandling/model/student.dart';

class StudentService {
  Future<List<Student>> fetchStudents() async {
    await Future.delayed(const Duration(seconds: 2));

    final rawData = [
      {'id': '2', 'name': 'Neo Sebastiene Halaba', 'age': 21, 'gpa': 1.5},
      {'id': '3', 'name': 'Jhetro Jade Tumayao', 'age': 21, 'gpa': 1.4},
      {'id': '4', 'name': 'JC Balicao', 'age': 21, 'gpa': 1.6},
    ];

    return rawData.map((data) => Student.fromMap(data)).toList();
  }
}