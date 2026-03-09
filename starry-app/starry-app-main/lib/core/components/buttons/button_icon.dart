import 'package:flutter/material.dart';
import 'package:starry_app/core/themes/colors.dart';

class ComponentButtonIcon extends StatelessWidget {
  const ComponentButtonIcon({
    super.key,
    this.widget,
    this.borderRadius,
    this.paddingHorizontal,
    this.paddingVertical,
    required this.onTap,
    this.colorBtn,
    this.widthBtn, this.iconColor, this.iconSize, this.iconData,
  });

  final Widget? widget;
  final double? borderRadius;
  final double? paddingHorizontal;
  final double? paddingVertical;
  final VoidCallback onTap;
  final Color? colorBtn;
  final double? widthBtn;
  final Color? iconColor;
  final double? iconSize;
  final IconData? iconData;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widthBtn,
      child: Material(
        color: colorBtn ?? AppColors.accentGrey,
        borderRadius: BorderRadius.circular(borderRadius ?? 10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius ?? 10),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: paddingHorizontal ?? 16.0,
              vertical: paddingVertical ?? 16,
            ),
            child: widget ?? Icon(iconData ?? Icons.upload, color: iconColor, size: iconSize,),
          ),
        ),
      ),
    );
  }
}
