import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:student_details_provider/models/student_model.dart';
import 'package:student_details_provider/services/student_details_adding_updating_service.dart';
import 'package:student_details_provider/widget/text_form_field.dart';

class AddAndUpdateStudentScreen extends StatefulWidget {
  final bool isEdit;
  final StudentModel? student;
  final int? index;
  const AddAndUpdateStudentScreen({
    super.key,
    required this.isEdit,
    this.student,
    this.index,
  });

  @override
  State<AddAndUpdateStudentScreen> createState() =>
      _AddAndUpdateStudentScreenState();
}

class _AddAndUpdateStudentScreenState extends State<AddAndUpdateStudentScreen> {
  final nameController = TextEditingController();

  final ageController = TextEditingController();

  final regNumController = TextEditingController();

  final phoneNumController = TextEditingController();

  File? imageFile;

  @override
  void initState() {
    super.initState();

    if (widget.isEdit && widget.student != null) {
      nameController.text = widget.student!.name;
      ageController.text = widget.student!.age.toString();
      regNumController.text = widget.student!.registerNumber;
      phoneNumController.text = widget.student!.phone;

      imageFile = File(widget.student!.imagePath);
    }
  }

  final formKey = GlobalKey<FormState>();

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        imageFile = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEdit ? 'Edit Student' : 'Add Student',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.navigate_before),
        ),
        elevation: 3,
      ),

      body: Form(
        key: formKey,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    child: Column(
                      children: [
                        SizedBox(height: 20),
                        CircleAvatar(
                          radius: 45,
                          backgroundImage: imageFile != null
                              ? FileImage(imageFile!)
                              : null,
                          child: imageFile == null
                              ? const Icon(Icons.add_a_photo)
                              : null,
                        ),

                        Padding(
                          padding: EdgeInsets.fromLTRB(30, 20, 30, 10),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            height: size.height * 0.05,
                            width: size.width * 0.8,
                            child: TextButton.icon(
                              onPressed: () {
                                pickImage();
                              },
                              label: Text(
                                'Upload Student Photo',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.blue.shade200,
                                ),
                              ),
                              icon: Icon(
                                Icons.image,
                                size: 20,
                                color: Colors.blue.shade200,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          'Tap to select a photo for the student.',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Student Name',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  CustomTextFormField(
                    controller: nameController,
                    keyboardType: TextInputType.name,
                    hintText: 'Enter your name',
                    labelText: 'Name',
                    prefixIcon: Icon(Icons.person),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Name is required';
                      }
                      if (value.trim().length < 3) {
                        return 'Name must be at least 3 characters';
                      }
                      return null;
                    },
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Age',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  CustomTextFormField(
                    controller: ageController,
                    hintText: 'Enter your age',
                    labelText: 'Age',
                    prefixIcon: Icon(Icons.cake_outlined),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Age is required';
                      }
                      final age = int.tryParse(value);
                      if (age == null || age <= 0 || age > 100) {
                        return 'Enter a valid age';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.number,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Register Number',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  CustomTextFormField(
                    controller: regNumController,
                    hintText: 'Enter your register number',
                    labelText: 'Register No',
                    prefixIcon: Icon(Icons.numbers),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Register number is required';
                      }

                      return null;
                    },
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Phone Number',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  CustomTextFormField(
                    controller: phoneNumController,
                    hintText: 'Enter you phone number',
                    labelText: 'phone',
                    prefixIcon: Icon(Icons.phone),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Phone number is required';
                      }
                      if (value.trim().length != 10) {
                        return 'Enter valid 10 digit phone number';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.number,
                    maxLength: 10,
                  ),

                  SizedBox(height: 50),
                  GestureDetector(
                    onTap: () {
                      if (formKey.currentState!.validate()) {
                        if (widget.isEdit) {
                          onUpdateStudentButtonClicked(
                            context,
                            widget.index!,
                            nameController,
                            ageController,
                            regNumController,
                            phoneNumController,
                            imageFile,
                          );
                        } else {
                          onAddStudentButtonClicked(
                            context,
                            nameController,
                            ageController,
                            regNumController,
                            phoneNumController,
                            imageFile,
                          );
                        }
                      }
                    },
                    child: Container(
                      width: size.width,
                      height: size.height * 0.06,
                      decoration: BoxDecoration(
                        color: Colors.blue.shade200,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                        child: Text(
                          widget.isEdit ? 'Update Student' : 'Add Student',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
