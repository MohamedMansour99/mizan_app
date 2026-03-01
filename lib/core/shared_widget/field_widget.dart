import 'package:flutter/material.dart';

class FieldWidget extends StatelessWidget {
  const FieldWidget({
    super.key,
    this.labelText,
    this.hintText,
    required this.controller,
    this.validator,
    this.radius = 0.0,
    this.keyboardType,
    this.isObscure = false, 
    this.suffixIcon,
  });

  final String? labelText, hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final double? radius;
  final TextInputType? keyboardType;
  final bool isObscure;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: Colors.blue,
      obscureText: isObscure,
      keyboardType: keyboardType,
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "this field is required";
        }
        return null;
      },
      decoration: InputDecoration(
        suffixIcon: suffixIcon,
        hintText: hintText,
        labelText: labelText,
        labelStyle: TextStyle(fontSize: 18, color: Colors.grey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(radius ?? 0)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(radius ?? 0)),
      ),
    );
  }
}
