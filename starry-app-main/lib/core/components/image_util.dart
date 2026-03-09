import 'package:flutter/material.dart';

class ImgUtil extends StatelessWidget {
  const ImgUtil({
    super.key,
    this.width,
    this.height,
    required this.assetString,
    this.widthContainer,
    this.heightContainer,
  });

  final double? widthContainer;
  final double? heightContainer;
  final double? width;
  final double? height;
  final String assetString;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widthContainer,
      height: heightContainer,
      child: Image.asset(assetString, width: width, height: height, fit: BoxFit.cover,),
    );
  }
}
