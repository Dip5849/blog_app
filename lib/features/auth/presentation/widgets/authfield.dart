import 'package:flutter/material.dart';

class Authfield extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final bool? hideText;
  const Authfield({super.key, required this.hintText, required this.controller, this.hideText = false});

  @override
  Widget build(BuildContext context) {


    return TextFormField(
      controller: controller,
      obscureText: hideText!,
      decoration: InputDecoration(
        hintText: hintText,
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please enter $hintText";
        }
        return null;
      },
    );
  }
}