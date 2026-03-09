import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:starry_app/app/app_state/bloc/bloc/authentication_bloc.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/app/routing/router.dart';
import 'package:starry_app/core/themes/colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late final AnimationController _controller;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {  
    super.initState();

    // 1. Start Animation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
    
    _pulseAnimation = Tween(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // 2. Start the Initialization Process
    _initializeApp();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _initializeApp() async {
  final startTime = DateTime.now();

  // 1. Tell Bloc to start loading (check session, etc.)
  context.read<AuthenticationBloc>().add(const AuthenticationEvent.appStarted());

  // 2. Wait for the Bloc to reach a "decided" state
  await context.read<AuthenticationBloc>().stream.firstWhere(
    (state) => state.maybeWhen(
      unknown: () => false,
      orElse: () => true,
    ),
  );

  // 3. Force the minimum 1-second delay
  final elapsed = DateTime.now().difference(startTime);
  const minWait = Duration(seconds: 2);
  if (elapsed < minWait) {
    await Future.delayed(minWait - elapsed);
  }

  // 4. Unlock the Gate and Move
  if (mounted) {
    debugPrint("Splash Timer Done. Redirecting...");
    routerRefresh.isEnabled = true; // Open the gate
    routerRefresh.notifyListeners(); // Force GoRouter to run the redirect logic
  }
}

 
@override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navyBlue,
      body: Center(
        child: ScaleTransition(
          scale: _pulseAnimation,
          child: Image.asset(AssetsImage.logoWhite, width: 120),
        ),
      ),
    );
  }
}
