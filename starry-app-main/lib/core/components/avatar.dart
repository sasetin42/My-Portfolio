import 'package:flutter/material.dart';
import 'package:starry_app/app/config/constant/assets.dart';

class AvatarComponent extends StatelessWidget {
  const AvatarComponent({
    super.key,
    this.radius = 42,
    this.assetPath,
    this.borderColor,
    this.disableBorder = false,
  });

  final double radius;
  final String? assetPath;
  final Color? borderColor;
  final bool disableBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: disableBorder
            ? null
            : Border.all(width: 2, color: borderColor ?? Colors.white24),
      ),

      child: Padding(
        padding: EdgeInsets.all(disableBorder ? 0 : 2.0),
        child: ClipOval(
          child: SizedBox(
            width: radius,
            height: radius,
            child: Image.asset(
              assetPath ?? ImageTeacherAvatar.teacher1,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
