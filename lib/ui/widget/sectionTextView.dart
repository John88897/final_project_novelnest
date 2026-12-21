import 'package:flutter/material.dart';

class Sectiontextview extends StatelessWidget {
  const new({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Text(text, style: const TextStyle(fontSize: 18, height: 1.6),);
  }
}
