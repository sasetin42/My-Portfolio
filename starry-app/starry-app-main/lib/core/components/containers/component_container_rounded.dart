import 'package:flutter/material.dart';

class ComponentContainerRounded extends StatelessWidget {
  const ComponentContainerRounded({
    super.key,
    required this.child,
    this.borderRasius,
    this.paddingH,
    this.paddingV,
    this.color,
    this.isTransparent = false, this.boxShadow,
  });

  final Widget child;
  final double? borderRasius;
  final double? paddingH;
  final double? paddingV;
  final Color? color;
  final bool isTransparent;
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: paddingV ?? 20,
        horizontal: paddingH ?? 20,
      ),
      decoration: BoxDecoration(

        color: isTransparent ? null : color ?? Colors.white,
        borderRadius: BorderRadius.circular(borderRasius ?? 12),
        boxShadow: boxShadow
      ),
      child: child,
    );
  }
}
