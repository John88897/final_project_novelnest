import 'package:flutter/material.dart';

class Appbutton extends StatelessWidget {
  const new({
    super.key,
    required this.label,
    required this.onPressed,
    this.isPrimary = true,
  });
  final String label;
  final VoidCallback? onPressed;
  final bool isPrimary;
  @override
  Widget build(BuildContext context) {
    final text = Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(label, textAlign: TextAlign.center),
    );
    return SizedBox(
      width: double.infinity,
      child: isPrimary? FilledButton(onPressed: onPressed, child: text): OutlinedButton(onPressed: onPressed, child: text)
    );
  }
}
