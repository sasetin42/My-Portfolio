
import 'package:flutter/material.dart';
import 'package:starry_app/core/utils/dimension.dart';

class PaddingComponent extends StatelessWidget {
  const PaddingComponent({
    super.key,
    this.horizontal = Dimension.paddingHorizontal,
    this.vertical,
    required this.child,
  });

  final double horizontal;
  final double? vertical;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(
        vertical: vertical ?? 0,
        horizontal: horizontal,
      ),
      child: child,
    );
  }
}