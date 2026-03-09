import 'package:flutter/material.dart';

class TextFieldAuth extends StatefulWidget {
  const TextFieldAuth({
    super.key,
    this.hintText = 'hintText',
    this.prefixIcon,
    required this.controller,
    this.validator,
    this.onChanged,
    this.focusNode,
    this.enableObscureText = false

  });

  final String? hintText;
  final IconData? prefixIcon;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final FocusNode? focusNode;
  final bool enableObscureText;

  @override
  State<TextFieldAuth> createState() => _TextFieldAuthState();
}

class _TextFieldAuthState extends State<TextFieldAuth> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.enableObscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5D6976).withAlpha(20),
            blurRadius: 40,
            offset: const Offset(0, 12), // x, y
          ),
        ],
      ),
      child: TextFormField(
        controller: widget.controller,
        validator: widget.validator,
        onChanged: widget.onChanged,
        focusNode: widget.focusNode,
        obscureText: widget.enableObscureText ? _obscureText : false,
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: TextStyle(color: Colors.grey.shade400),

          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 8),
            child: Icon(
              widget.prefixIcon ?? Icons.mail_outline_rounded,
              color: Colors.grey.shade400,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 0,
            minHeight: 0,
          ),
           /// 👁 Show / hide icon only for password fields
          suffixIcon: widget.enableObscureText
              ? IconButton(
                  icon: Icon(
                    _obscureText
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: Colors.grey.shade400,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
              : null,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(100),
          ),
        ),
      ),
    );
  }
}
