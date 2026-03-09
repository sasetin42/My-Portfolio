import 'package:flutter/widgets.dart';
import 'package:starry_app/core/utils/dimension.dart';

class ComponentPadding extends StatelessWidget {
  const ComponentPadding({
    super.key,
    required this.child,
    this.paddingH,
    this.paddingV,
  });

  final Widget child;
  final double? paddingH;
  final double? paddingV;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(
        horizontal: paddingH ?? Dimension.of(context).paddingScreenHorizontal,
        // vertical: paddingV ?? Dimension.of(context).paddingScreenVertical,
        vertical: paddingV ?? 0,
      ),
      child: child,
    );
    
  }
}
