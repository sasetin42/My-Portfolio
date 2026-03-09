
import 'package:flutter/material.dart';

class UtilCircleProgressBar extends StatelessWidget {
  const UtilCircleProgressBar({
    super.key,  this.width = 22, this.strokeWidth,  this.color = Colors.white,
  });

  final double width;
  final double? strokeWidth;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: width,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth ?? 2.2,
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }
}