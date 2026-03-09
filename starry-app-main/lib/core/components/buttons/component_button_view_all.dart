import 'package:flutter/material.dart';
import 'package:starry_app/core/utils/text.dart';

class ComponentViewAllButton extends StatelessWidget {
  const ComponentViewAllButton({
    super.key,
    required this.label,
    required this.onTap,
    this.colorLabel = const Color(0xFF9C89FA),
    this.iconColor = const Color(0xFF9C89FA), this.iconSize,
  });

  final String label;
  final VoidCallback onTap;
  final Color colorLabel;
  final Color iconColor;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          LabelTextUtil(
            text: label,
            size: LabelSize.large,
            fontWeight: FontWeight.w600,
            textColor: colorLabel,
          ),
          const SizedBox(width: 4, height: 0.0),
           Icon(
            Icons.arrow_forward_ios_rounded,
            size: iconSize ?? 14,
            color: iconColor,
          ),
        ],
      ),
    );
  }
}
