import 'package:hive/hive.dart';

part 'student_model.g.dart';

@HiveType(typeId: 0)
class StudentModel extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  int age;

  @HiveField(2)
  String registerNumber;

  @HiveField(3)
  String phone;

  @HiveField(4)
  String imagePath;  

  StudentModel({
    required this.name,
    required this.age,
    required this.registerNumber,
    required this.phone,
    required this.imagePath,
  });
}
