import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_details_provider/models/student_model.dart';
import 'package:student_details_provider/provider/student_provider.dart';

Future<void> onAddStudentButtonClicked(
  BuildContext context,
  TextEditingController nameController,
  TextEditingController ageController,
  TextEditingController registerNumController,
  TextEditingController phoneController,
  File? imageFile,
) async {
  final name = nameController.text.trim();
  final age = ageController.text.trim();
  final regnum = registerNumController.text.trim();
  final phone = phoneController.text.trim();

  if (name.isEmpty || age.isEmpty || regnum.isEmpty || phone.isEmpty) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
    return;
  }

  if (imageFile == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Please select student photo',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: Colors.black87,
        duration: Duration(seconds: 2),
        elevation: 6,
      ),
    );

    return;
  }

  final student = StudentModel(
    name: name,
    age: int.parse(age),
    registerNumber: regnum,
    phone: phone,
    imagePath: imageFile.path,
  );

  await context.read<StudentProvider>().addStudent(student);
  Navigator.pop(context);

  
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: const Text(
        "Student details saved successfully",
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.black87,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      duration: const Duration(seconds: 2),
      elevation: 6,
    ),
  );
}

Future<void> onUpdateStudentButtonClicked(
  BuildContext context,
  int index,
  TextEditingController nameController,
  TextEditingController ageController,
  TextEditingController registerNumController,
  TextEditingController phoneController,
  File? imageFile,
) async {
  final name = nameController.text.trim();
  final age = ageController.text.trim();
  final regnum = registerNumController.text.trim();
  final phone = phoneController.text.trim();

  if (name.isEmpty || age.isEmpty || regnum.isEmpty || phone.isEmpty) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Please fill all fields')));
    return;
  }

  if (imageFile == null) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Please select a student photo')));
    return;
  }

  final updatedStudent = StudentModel(
    name: name,
    age: int.parse(age),
    registerNumber: regnum,
    phone: phone,
    imagePath: imageFile.path,
  );

  context.read<StudentProvider>().updateStudent(index, updatedStudent);

  Navigator.pop(context);

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: const Text(
        "Student details updated successfully",
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.black87,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      duration: const Duration(seconds: 2),
      elevation: 6,
    ),
  );
}
