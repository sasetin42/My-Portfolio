import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:starry_app/core/themes/colors.dart';

class CircleProfileAvatar extends StatelessWidget {
  const CircleProfileAvatar({
    super.key,
    this.isNotNull,
    this.avatarData,
    this.nullValue,
    this.radius, this.onTap,
  });

  final bool? isNotNull;
  final Uint8List? avatarData;
  final Widget? nullValue;
  final double? radius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: isNotNull != null
          ? CircleAvatar(
              radius: radius ?? 40,
              backgroundImage: MemoryImage(avatarData!),
            )
          : CircleAvatar(
              radius: radius ?? 32,
              backgroundColor: AppColors.lightBlueContainer,
              child: const Text(
                "",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
    );
  }
}
