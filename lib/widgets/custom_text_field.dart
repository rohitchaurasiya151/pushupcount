import 'package:flutter/material.dart';
import '../core/app_export.dart';

class CustomInputField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final double fontSize;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final Color textColor;

  const CustomInputField({
    super.key,
    required this.controller,
    required this.hintText,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.fontSize = 24,
    this.fontWeight = FontWeight.bold,
    this.textAlign = TextAlign.center,
    this.textColor = Colors.black38,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      
      controller: controller,
      textAlign: textAlign,
      keyboardType: keyboardType,
      style: TextStyle(
        fontWeight: fontWeight,
        fontSize: fontSize.fSize,
        color: textColor,
      ),
      decoration: InputDecoration(
        hintText: hintText,hintStyle: TextStyle(
        fontWeight: fontWeight,
        color: textColor,
      ), 
        border: InputBorder.none,
      ),
      validator: validator,
    );
  }
}
