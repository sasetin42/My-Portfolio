
import 'package:flutter/material.dart';

class DropdownButtonUtility<T> extends StatelessWidget {
  const DropdownButtonUtility({super.key, this.hintText, this.items, this.onChanged});

  final String? hintText;
  final List<DropdownMenuItem<T>>? items;
  final Function(T?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      icon: const Icon(Icons.keyboard_arrow_down_rounded),
      hint: Text(
        // <-- put hint here
        hintText ?? 'Month',
        style: const TextStyle(
          color: Color.fromARGB(255, 32, 32, 32),
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      
      
     
      borderRadius: BorderRadius.circular(20),
      // style: Theme.of(context).textTheme.titleSmall,
      menuMaxHeight: 500,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        isDense: true,
        filled: true,
        fillColor: const Color(0xFFF5F5F5),
      ),
      
      items: items,
      onChanged: onChanged
    );
  }
}