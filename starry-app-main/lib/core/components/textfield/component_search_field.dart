import 'package:flutter/material.dart';

class ComponentSearchField extends StatelessWidget {
  final String? hintText;
  final Function(String) onChanged;
  final TextEditingController? controller;
  final Color fillColor;

  const ComponentSearchField({
    super.key,
    this.hintText = 'Search...',
    required this.onChanged,
    this.controller,
    this.fillColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: fillColor, // light background
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
