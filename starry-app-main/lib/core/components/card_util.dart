import 'package:flutter/material.dart';

class CardUtil extends StatelessWidget {
  const CardUtil({
    super.key,
    this.child,
    this.borderRadius,
    this.paddingVertical,
    this.paddingHorizontal,
    this.color,
    this.onTap,
    this.isButton,
    this.elevation,
    this.expand = false,
  });

  final Widget? child;
  final double? borderRadius;
  final double? paddingVertical;
  final double? paddingHorizontal;
  final Color? color;
  final VoidCallback? onTap;
  final bool? isButton;
  final double? elevation;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color ?? const Color(0xFF4D85BA),
      elevation: elevation ?? 0,
      borderRadius: BorderRadius.circular(borderRadius ?? 10),
      child: isButton ?? false
          ? InkWell(
              borderRadius: BorderRadius.circular(borderRadius ?? 10),
              onTap: onTap,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: paddingVertical ?? 26.0,
                  horizontal: paddingHorizontal ?? 24,
                ),
                child: child,
              ),
            )
          : Padding(
              padding: EdgeInsets.symmetric(
                vertical: paddingVertical ?? 26.0,
                horizontal: paddingHorizontal ?? 24,
              ),
              child: expand
                  ? SizedBox.expand(
                      // 👈 only expands when parent has a defined height
                      child: child,
                    )
                  : child,
            ),
    );
  }
}
