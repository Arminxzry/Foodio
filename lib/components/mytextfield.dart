import 'package:flutter/material.dart';
import 'package:foodio/constants.dart';

class MyTextField extends StatelessWidget {
  final String hinttext;
  final IconData? prefixIcon;

  const MyTextField({super.key, required this.hinttext, this.prefixIcon});

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: Colors.black54,
      decoration: InputDecoration(
        prefixIcon: Icon(prefixIcon, color: Colors.grey),
        filled: true,
        fillColor: Color(0xffF5F5F5),
        focusColor: Color(0xffF5F5F5),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0xffF5F5F5)),
          borderRadius: BorderRadius.circular(12),
        ),
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0xffF5F5F5)),
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0xffF5F5F5)),
          borderRadius: BorderRadius.circular(12),
        ),
        hintText: hinttext,
        hintStyle: searchHintText,
      ),
    );
  }
}
