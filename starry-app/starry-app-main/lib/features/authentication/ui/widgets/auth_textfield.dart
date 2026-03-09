import 'package:flutter/material.dart';
import 'package:starry_app/core/themes/colors.dart';

class AuthTextField extends StatefulWidget {
  const AuthTextField({
    super.key,
    this.hintText,
    this.prefixIcon,
    this.disablePrefix,
    this.filledColor,
    this.colorHintText,
    this.widthPrefixConstraints,
    this.controller,
    this.validator,
    this.enableObscureText,
    this.viewObscureText,
    this.onChanged,
    this.focusnode,
    this.autovalidateMode, this.enable = true, this.textAlign, this.initialValue,
  });

  final String? hintText;
  final IconData? prefixIcon;
  final bool? disablePrefix;
  final Color? filledColor;
  final Color? colorHintText;
  final double? widthPrefixConstraints;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool? enableObscureText;
  final bool? viewObscureText;
  final bool? enable;
  final TextAlign? textAlign;

  final AutovalidateMode? autovalidateMode;
  final FocusNode? focusnode;
  final Function(String)? onChanged;
  final String? initialValue;

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool _viewObscureText = true;
  // bool? _errorState;
  // String? _errorText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: widget.initialValue,
      controller: widget.controller,
      autovalidateMode: widget.autovalidateMode,
      validator: widget.validator,
      focusNode: widget.focusnode,
      enabled: widget.enable,
      textAlign: widget.textAlign ?? TextAlign.start,

      //  (value) {
      //   final result = widget.validator?.call(value);
      //   setState(() {
      //     _errorText = result;
      //     _errorState != null;
      //   });
      //   return result; // keep border red
      // },
      obscureText: (widget.enableObscureText ?? false)
          ? _viewObscureText
          : false,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 10,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        hintText: widget.hintText ?? 'Username',
        hintStyle: TextStyle(
          color:
              widget.colorHintText ?? const Color.fromARGB(131, 158, 158, 158),
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        
        isDense: true,
        filled: true,
        fillColor: widget.filledColor ?? AppColors.white,
        prefixIcon: (widget.disablePrefix ?? false)
            ? null
            : Padding(
                padding: const EdgeInsets.only(left: 16.0, right: 4),
                child: Icon(
                  // _errorState ?? false
                  // ? Icons.error
                  // :
                  (widget.prefixIcon ?? Icons.person),
                  color:
                      //  _errorState ?? false ? const Color(0xFFE74C3C) :
                      AppColors.grey,
                  size: 24,
                ),
              ),
        prefixIconConstraints: BoxConstraints(
          minWidth: widget.widthPrefixConstraints ?? 30,
          minHeight: 0,
        ),
        suffixIcon: (widget.enableObscureText ?? false)
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _viewObscureText = !_viewObscureText;
                  });
                },
                icon: Icon(
                  _viewObscureText ? Icons.visibility : Icons.visibility_off,
                ),
              )
            : null,

        // enabledBorder: OutlineInputBorder(
        //   // borderSide: BorderSide(color: Colors.grey.shade400, width: 1),
        //   borderRadius: BorderRadius.circular(8),
        // ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.blueBtn, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.error,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.error,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),

        // error: Row(
        //   children: [
        //     const Icon(Icons.error, color: Color(0xFFE74C3C), size: 16),
        //     const SizedBox(width: 6),
        //     const Text("Invalid email address"),
        //   ],
        // ),
        // errorText: _errorState ?? false ? _errorText : null, // shows error message
        errorStyle: TextStyle(
          color: Theme.of(context).colorScheme.error,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
