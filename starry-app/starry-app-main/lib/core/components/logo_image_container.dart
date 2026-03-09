
import 'package:flutter/material.dart';
import 'package:starry_app/app/config/constant/assets.dart';

class LogoImageContainer extends StatelessWidget {
  const LogoImageContainer({
    super.key,
    this.width,
    this.height,
    this.setLogoToWhite,
  });
  final double? width;
  final double? height;
  final bool? setLogoToWhite;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 140,
      height: height ?? 140,
      child: Image.asset(
        (setLogoToWhite ?? false)
            ? AssetsImage.logoWhite
            : AssetsImage.logoBlack,
      ),
    );
  }
}