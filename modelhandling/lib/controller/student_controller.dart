import 'package:modelhandling/model/student2.dart';

 class StudentController {

  // Internal list to store all students
  final List<Student> _students = [];

    // Get all students (read-only copy)
   List<Student> getAllStudents() {
    return List.unmodifiable(_students);
  }

   // Add a new student to the list
  void addStudent(String id, String name, String course, double gpa) {
    final student = Student(id: id, name: name, course: course, gpa: gpa);
    _students.add(student);
  }

   // Find a student by their ID
  Student? findById(String id) {
    try {
      return _students.firstWhere((s) => s.id == id);
    } catch (e) {
      return null; // Not found
    }
  }

 

  // Delete a student by their ID

  bool deleteStudent(String id) {

    final index = _students.indexWhere((s) => s.id == id);

    if (index != -1) {

      _students.removeAt(index);

      return true;

    }

    return false;

  }

  bool updateStudent(String id, String newName, String newCourse, double newGpa) {
    for (int i = 0; i < _students.length; i++ ) { if (_students[i].id == id)
    // Create a new Student with updated fields _students[i]
    {Student(  id: _students[i].id, name: newName, course: _students[i].course, gpa: newGpa, 
    ); return true; } } return false;
  }


 

  // Get total count of students

  int getCount() {

    return _students.length;

  }

}

 