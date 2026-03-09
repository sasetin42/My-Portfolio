import 'package:flutter/material.dart';

class ErrorContainer extends StatelessWidget {
  final String message;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry padding;

  const ErrorContainer({
    super.key,
    required this.message,
    this.backgroundColor,
    this.textStyle,
    this.padding = const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: backgroundColor ?? Theme.of(context).colorScheme.error,
            ),
            child: Text(
              message,
              style:
                  textStyle ??
                  TextStyle(color: Theme.of(context).colorScheme.onError),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}
