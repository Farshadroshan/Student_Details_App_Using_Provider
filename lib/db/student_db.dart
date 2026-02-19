import 'package:hive/hive.dart';
import '../models/student_model.dart';

class StudentDB {
  static final Box<StudentModel> _box = Hive.box<StudentModel>('students');

  static List<StudentModel> getAllStudents() {
    return _box.values.toList();
  }

  static Future<void> addStudent(StudentModel student) async {
    await _box.add(student);
  }

  static Future<void> deleteStudent(int index) async {
    await _box.deleteAt(index);
  }

  static Future<void> updateStudent(int index, StudentModel student) async {
    await _box.putAt(index, student);
  }
}