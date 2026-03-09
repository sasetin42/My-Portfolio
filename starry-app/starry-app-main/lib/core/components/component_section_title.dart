
import 'package:flutter/material.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/components/buttons/component_button_view_all.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';

class ComponentSectionTitle extends StatelessWidget {
  const ComponentSectionTitle({
    super.key,
    required this.context,
    required this.title,
    required this.onTap,
    required this.labelExpandContent,
  });

  final BuildContext context;
  final String title;
  final VoidCallback onTap;
  final String labelExpandContent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Dimension.of(context).paddingScreenHorizontal,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          HeadingTextUtil(
            text: title,
            fontWeight: FontWeight.w700,
            size: HeadingSize.medium,
            maxLines: 2,
            textColor: AppColors.navyBlue,
          ),
          ComponentViewAllButton(label: labelExpandContent, onTap: onTap, colorLabel: AppColors.navyBlue, iconColor: AppColors.navyBlue,),
        ],
      ),
    );
  }
}
