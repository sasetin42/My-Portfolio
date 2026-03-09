import 'package:flutter/material.dart';

abstract final class Dimension {
  const Dimension();

  static const double paddingHorizontal = 16.0;
  static const double paddingVertical = 16.0;

  double get paddingScreenHorizontal;
  double get paddingScreenVertical;

  EdgeInsets get edgeInsetsHorizontal =>
      EdgeInsets.symmetric(horizontal: paddingScreenHorizontal);

  EdgeInsets get edgeInsetsScreenSymmetric => EdgeInsets.symmetric(
    horizontal: paddingScreenHorizontal,
    vertical: paddingScreenVertical,
  );

  static const Dimension mobile = _DimensionMobile();
  static const Dimension tablet = _DimensionTablet();

  // factory Dimension.of(BuildContext context) =>
  //     switch (MediaQuery.sizeOf(context).width) {
  //       > 600 && < 840 => tablet,
  //       _ => mobile,
  //     };

  factory Dimension.of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width > 600 && width < 840) {
      return tablet;
    } else {
      return mobile;
    }
  }
}

final class _DimensionMobile extends Dimension {
  const _DimensionMobile();

  @override
  double get paddingScreenHorizontal => 16;

  @override
  double get paddingScreenVertical => 16;
}

final class _DimensionTablet extends Dimension {
  const _DimensionTablet();

  @override
  double get paddingScreenHorizontal => 32;

  @override
  double get paddingScreenVertical => 32;
}
