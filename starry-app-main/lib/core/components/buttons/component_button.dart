import 'package:flutter/material.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/text.dart';

class ComponentButton extends StatelessWidget {
  const ComponentButton({
    super.key,
    this.label = 'button',
    this.paddingVertical = 10,
    this.paddingHorizontal = 16,
    this.color = Colors.blue,
    required this.onTap,
    this.fontWeight = FontWeight.w700,
    this.labelColor = Colors.white,
    this.borderRadius = 200,
    this.isExpanded = false,
    this.isInkWell = false,
  });

  final String label;
  final double paddingVertical;
  final double paddingHorizontal;
  final Color color;
  final VoidCallback onTap;
  final FontWeight fontWeight;
  final Color labelColor;
  final double borderRadius;

  final bool isExpanded;
  final bool isInkWell;

  @override
  Widget build(BuildContext context) {
    return isInkWell
        ? Material(
            color: color,
            borderRadius: BorderRadius.circular(borderRadius),

            child: InkWell(
              borderRadius: BorderRadius.circular(borderRadius),
              onTap: onTap,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: paddingVertical,
                  horizontal: paddingHorizontal,
                ),
                child: isExpanded
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          LabelTextUtil(
                            text: label,
                            textColor: labelColor,
                            fontWeight: fontWeight,
                            textAlignment: TextAlign.center,
                          ),
                        ],
                      )
                    : LabelTextUtil(
                        text: label,
                        textColor: labelColor,
                        fontWeight: fontWeight,
                         textAlignment: TextAlign.center,
                      ),
              ),
            ),
          )
        : ComponentButtonScale(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: paddingVertical,
                horizontal: paddingHorizontal,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius),
                color: color,
              ),
              child: isExpanded
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        LabelTextUtil(
                          text: label,
                          textColor: labelColor,
                          fontWeight: fontWeight,
                        ),
                      ],
                    )
                  : LabelTextUtil(
                      text: label,
                      textColor: labelColor,
                      fontWeight: fontWeight,
                    ),
            ),
          );
  }
}
