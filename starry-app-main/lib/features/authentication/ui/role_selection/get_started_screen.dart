import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/components/buttons/buttons.dart';
import 'package:starry_app/core/components/logo_image_container.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF001C35),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LogoImageContainer(
                        setLogoToWhite: true,
                        height: 180,
                        width: 250,
                      ),
                    ],
                  ),
                  const SizedBox(height: 70),
                  SizedBox(
                    width: 200,
                    child: BtnPrimaryUtil(
                      txtButton: "Let's get started",
                      fontWeight: FontWeight.w600,
                      sizeFont: 16,
                      borderRadius: 10,
                      borderWidth: 1,
                      paddingVertical: 10,
                      paddingHorizontal: 0,
                      colorBtn: const Color(0xFF051339),
                      onTap: () {
                        context.go(OnBoardingRoutes.authChoice);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
