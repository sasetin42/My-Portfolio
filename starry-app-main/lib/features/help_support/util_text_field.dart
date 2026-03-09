
import 'package:flutter/material.dart';

class UtilTextField extends StatelessWidget {
  const UtilTextField({super.key, this.hintText = ''});

  final String hintText;
  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        // isDense: true,
        hintText: hintText,
        prefixIcon: const Padding(
          padding: EdgeInsets.only(left: 20.0, right: 8),
          child: Icon(Icons.search_rounded),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        fillColor: Colors.white,
        filled: true,

        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
