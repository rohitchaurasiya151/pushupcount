import 'package:flutter/material.dart';

class CustomInputField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final double fontSize;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final Color textColor;
  final Color enterdTextColor;
  final void Function(String)? onChange;

  const CustomInputField({
    super.key,
    required this.controller,
    required this.hintText,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.fontSize = 24,
    this.fontWeight = FontWeight.bold,
    this.textAlign = TextAlign.center,
    required this.textColor,
    this.enterdTextColor = const Color(0xff051859),
    this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      textAlign: textAlign,
      keyboardType: keyboardType,
      style: TextStyle(
        fontWeight: fontWeight,
        fontSize: fontSize,
        color: enterdTextColor,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          fontWeight: fontWeight,
          color: textColor,
        ),
        border: InputBorder.none,
      ),
      onChanged: onChange,
      validator: validator,
    );
  }
}
