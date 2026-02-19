import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_details_provider/provider/student_provider.dart';
import 'package:student_details_provider/screens/add_and_update_student_screen.dart';
import 'package:student_details_provider/widget/custom_student_details.dart';

class StudentDetailsScreen extends StatelessWidget {
  final int index;
  const StudentDetailsScreen({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
  
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Student Detials',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context, true);
          },
          icon: Icon(Icons.navigate_before),
        ),
        elevation: 3,
      ),

      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 50),
        child:
            SizedBox(
              width: double.infinity,
              height: size.height * 0.4,
              child: Consumer<StudentProvider>(
                builder: (context, provider, child) {
                  final student = provider.students[index];
                  if(provider.students.isEmpty || index >= provider.students.length){
                    return const Center(child: Text('Student not found'),);
                  }
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Column(
                          children: [
                            const SizedBox(height: 20),
                            CircleAvatar(
                              radius: 45,
                              backgroundImage: FileImage(File(student.imagePath)),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              student.name,
                              style: const TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 20),
                
                            StudentDetialsWidget(
                              text: 'Age',
                              data: '${student.age} year old',
                            ),
                            const Divider(endIndent: 20, indent: 20),
                            StudentDetialsWidget(
                              text: 'Register No',
                              data: student.registerNumber,
                            ),
                            const Divider(endIndent: 20, indent: 20),
                            StudentDetialsWidget(
                              text: 'Phone No',
                              data: student.phone,
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 4,
                        right: 4,
                        child: IconButton(
                          icon: const Icon(Icons.edit, color: Colors.grey),
                          onPressed: () {
                           Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AddAndUpdateStudentScreen(
                                  isEdit: true,
                                  student: student,
                                  index: index,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
                },
              ),
            ),
      ),
    );
  }
}
