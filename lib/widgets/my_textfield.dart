import 'package:flutter/material.dart';

class MyTextfield extends StatelessWidget {

  final String name;
  final TextEditingController controller;
  const MyTextfield({super.key, required this.name, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: name,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20)
        )
      ),
    );
  }
}