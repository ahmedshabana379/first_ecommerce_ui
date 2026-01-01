
import 'package:flutter/material.dart';

class CustomPasswordField extends StatefulWidget {
  final String hintText;
  bool isHiding = false;

   CustomPasswordField({

    super.key, required this.hintText, this.isHiding=true,
  });

  @override
  State<CustomPasswordField> createState() => _AppFieldState();
}

class _AppFieldState extends State<CustomPasswordField> {
  @override
  Widget build(BuildContext context) {

    return TextFormField(
      obscureText: widget.isHiding,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TextStyle(color: Color(0xffAC8E71)),
        suffixIcon: GestureDetector(
          onTap: () {
            setState(() {
              widget.isHiding = !widget.isHiding;
            });
          },
          child: Icon(
            widget.isHiding ? Icons.visibility: Icons.visibility_off,
            color: Color(0xffFF5E00),
          ),
        ),
        filled: true,
        fillColor: Color(0xffF3F3F3),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xffFF5E00)),
        ),
      ),
    );
  }
}