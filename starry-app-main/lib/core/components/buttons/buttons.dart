import 'package:flutter/material.dart';
import 'package:starry_app/core/utils/text.dart';

class BtnBackUtil extends StatelessWidget {
  const BtnBackUtil({
    super.key,
    required this.onTap,
    this.iconSize,
    this.iconColor,
    this.icon,
  });
  final VoidCallback onTap;
  final double? iconSize;
  final Color? iconColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        icon ?? Icons.arrow_back_rounded,
        size: iconSize ?? 24,
        color: iconColor ?? Colors.white,
      ),
    );
  }
}

class BtnPrimaryUtil extends StatelessWidget {
  const BtnPrimaryUtil({
    super.key,
    this.colorBtn,
    required this.onTap,
    this.paddingVertical,
    this.paddingHorizontal,
    this.txtButton,
    this.colorTxt,
    this.borderRadius,
    this.sizeFont,
    this.fontWeight,
    this.borderWidth,
    this.colorBorder,
    this.width,
    this.isOnSurface,
    this.customContent,
    this.rowAlignment,
  });

  final Color? colorBtn;
  final VoidCallback onTap;
  final double? paddingVertical;
  final double? paddingHorizontal;
  final String? txtButton;
  final Color? colorTxt;
  final double? sizeFont;
  final FontWeight? fontWeight;
  final double? borderWidth;
  final Color? colorBorder;
  final double? borderRadius;
  final double? width;
  final bool? isOnSurface;
  final List<Widget>? customContent;
  final MainAxisAlignment? rowAlignment;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular((borderRadius ?? 50) + 1),
        border: borderWidth != null
            ? BoxBorder.all(
                width: borderWidth ?? 1,
                color:
                    colorBorder ??
                    Theme.of(context).colorScheme.onInverseSurface,
              )
            : null,
      ),
      child: Material(
        color: colorBtn ?? Theme.of(context).colorScheme.secondary,
        borderRadius: BorderRadius.circular(borderRadius ?? 50),
        child: InkWell(
          borderRadius: BorderRadius.circular(borderRadius ?? 50),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: paddingHorizontal ?? 32,
              vertical: paddingVertical ?? 16,
            ),
            child: Row(
              mainAxisAlignment:
                  rowAlignment ??
                  ((customContent != null)
                      ? MainAxisAlignment.spaceBetween
                      : MainAxisAlignment.center),
              children:
                  customContent ??
                  [
                    LabelTextUtil(
                      text: txtButton ?? "Sign up",
                      customFontSize: sizeFont ?? 20,
                      fontWeight: fontWeight,

                      textColor:
                          colorTxt ??
                          (isOnSurface ?? false
                              ? Theme.of(context).colorScheme.onSurface
                              : Theme.of(context).colorScheme.onPrimary),
                    ),
                  ],
            ),
          ),
        ),
      ),
    );
  }
}
