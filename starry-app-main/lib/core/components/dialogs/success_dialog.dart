import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:starry_app/app/config/constant/assets.dart';



class SuccessAnimation extends StatefulWidget {
  final VoidCallback onFinished;

  const SuccessAnimation({super.key, required this.onFinished});

  @override
  State<SuccessAnimation> createState() => SuccessAnimationState();
}

class SuccessAnimationState extends State<SuccessAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _hasCalledFinished = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  // Called when Lottie composition is loaded
  void _onLottieLoaded(LottieComposition composition) async {
    // Set the duration from the Lottie file
    _controller.duration = composition.duration;
    
    // Play the animation
    await _controller.forward(from: 0);

    // Keep the success shown for a moment
    // await Future.delayed(const Duration(milliseconds: 800));

    // Call onFinished only once
    if (mounted && !_hasCalledFinished) {
      _hasCalledFinished = true;
      widget.onFinished();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Lottie.asset(
        AnimationsApp.success, // Replace with: AnimationsApp.success
        key: UniqueKey(),
        height: 160,
        width: 160,
        repeat: false,
        animate: true,
        controller: _controller,
        onLoaded: _onLottieLoaded, // Use the method reference
      ),
    );
  }
}