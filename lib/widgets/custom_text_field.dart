import 'package:flutter/material.dart';

class ModernTextField extends StatelessWidget {
  final String hintText;
  final double height;
  final TextEditingController? controller;
  final int? maxLines;

  const ModernTextField({
    super.key,
    required this.hintText,
    this.height = 250,
    this.controller,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(16),
      shadowColor: Colors.black26,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: TextField(
          controller: controller,
          maxLines: maxLines ?? (height > 80 ? null : 1),
          style: const TextStyle(fontSize: 16),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(color: Colors.grey[500]),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
