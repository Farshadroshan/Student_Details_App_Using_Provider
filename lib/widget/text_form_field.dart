
import 'package:flutter/material.dart';


class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.labelText,
    required this.prefixIcon,
    required this.validator,
    required this.keyboardType,
    this.maxLength,
  });

  final TextEditingController controller;
  final String hintText;
  final String labelText;
  final Icon prefixIcon;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyboardType,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: validator,
      controller: controller,
      maxLength: maxLength,
      decoration: InputDecoration(
        hintText:  hintText,
        labelText: labelText,
        prefixIcon: prefixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),

        ),
      ),
    );
  }
}
