
import 'package:flutter/material.dart';

class AppField extends StatelessWidget {
  final String hintText;
final Widget? suffixIcon;
  const AppField({
    super.key, required this.hintText, this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Color(0xffAC8E71)),
        suffixIcon: Icon(
          suffixIcon as IconData?,
          color: Color(0xffFF5E00),
        ),
        filled: true,
        fillColor: Color(0xffF3F3F3),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xffFF5E00)),
        ),errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}