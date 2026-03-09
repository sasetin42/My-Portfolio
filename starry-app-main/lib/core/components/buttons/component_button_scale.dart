import 'package:flutter/material.dart';
import 'package:starry_app/core/logger/logger.dart';

class ComponentButtonScale extends StatefulWidget {
  const ComponentButtonScale({
    super.key,
    required this.child,
    this.scaleTo = 0.95,
    this.opacityTo = 0.70,
    this.duration = const Duration(milliseconds: 120),
    this.curve = Curves.easeInOut,
    required this.onTap,
    this.behavior,
    this.disableOpacity = false,
  });

  final Widget child;
  final double scaleTo;
  final double opacityTo;
  final Duration duration;
  final Curve curve;
  final VoidCallback onTap;
  final HitTestBehavior? behavior;
  final bool disableOpacity;

  @override
  State<ComponentButtonScale> createState() => _ComponentButtonScaleState();
}

class _ComponentButtonScaleState extends State<ComponentButtonScale> {
  double _scale = 1.0;
  double _opacity = 1.0;
  bool _isAnimating = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: widget.behavior ?? HitTestBehavior.deferToChild,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,

      child: AnimatedScale(
        scale: _scale,
        curve: widget.curve,
        duration: widget.duration,
        child: widget.disableOpacity
            ? widget.child
            : AnimatedOpacity(
                opacity: _opacity,
                duration: widget.duration,
                child: widget.child,
              ),
      ),
    );
  }

  void _onTapCancel() {
    appLogger.i("onTap Cancel");
    setState(() {
      _scale = 1.0;
      _opacity = 1.0;
      _isAnimating = false;
    });
  }

  void _onTapUp(details) {
    appLogger.i("onTap Up");
    Future.delayed(widget.duration, () {
      if (mounted && _isAnimating) {
        setState(() {
          _scale = 1.0;
          _opacity = 1.0;
          _isAnimating = false;
        });
      }
    });
    widget.onTap.call();
  }

  void _onTapDown(details) {
    appLogger.i("onTap Down");
    setState(() {
      _scale = widget.scaleTo;
      _opacity = widget.opacityTo;
      _isAnimating = true;
    });
  }
}
