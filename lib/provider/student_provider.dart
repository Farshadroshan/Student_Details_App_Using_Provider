import 'package:flutter/material.dart';
import 'package:student_details_provider/db/student_db.dart';
import 'package:student_details_provider/models/student_model.dart';

class StudentProvider extends ChangeNotifier {
  List<StudentModel> _students = [];
  List<StudentModel> _filterdStudents = [];
  List<StudentModel> get students =>
      _filterdStudents.isEmpty ? _students : _filterdStudents;

  StudentProvider() {
    loadStudents();
  }

  void loadStudents() {
    _students = StudentDB.getAllStudents();
    notifyListeners();
  }

  void searchStudents(String query) {
    if (query.isEmpty) {
      _filterdStudents = [];
    } else {
      _filterdStudents = students
          .where(
            (student) =>
                student.name.toLowerCase().contains(query.toLowerCase())
          )
          .toList();
    }
    notifyListeners();
  }

  void clearSearch(){
    _filterdStudents =[];
    notifyListeners();
  }

  Future<void> addStudent(StudentModel student) async {
    await StudentDB.addStudent(student);
    loadStudents();
  }

  Future<void> deleteStudent(int index) async {
    await StudentDB.deleteStudent(index);
    loadStudents();
  }

  Future<void> updateStudent(int index, StudentModel student) async {
    await StudentDB.updateStudent(index, student);
    loadStudents();
  }
}
