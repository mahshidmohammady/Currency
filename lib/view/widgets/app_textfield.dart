import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({super.key, required this.text, required this.hintText});

  final String text;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(text, style: TextStyle(fontWeight: FontWeight.bold)),
        TextField(
          decoration:InputDecoration(
            hintText: hintText,
          ) ,
        ),
      ],
    );
  }
}
