import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/components/buttons/buttons.dart';
import 'package:starry_app/core/components/logo_image_container.dart';

class AuthChoiceScreen extends StatelessWidget {
  const AuthChoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: const Color(0xFF051339),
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
                  Column(
                    children: [
                      BtnPrimaryUtil(
                        txtButton: "Sign Up",
                        fontWeight: FontWeight.w600,
                        sizeFont: 16,
                        borderRadius: 10,
                        paddingVertical: 10,
                        borderWidth: 1,
                        paddingHorizontal: 0,
                        colorBtn: const Color(0xFF051339),
                        onTap: () {
                          context.push(AuthenticationRoutes.signup);
                        },
                      ),
                      const SizedBox(height: 24),
                      BtnPrimaryUtil(
                        txtButton: "I already have an account",
                        fontWeight: FontWeight.w600,
                        sizeFont: 16,
                        borderRadius: 10,
                        borderWidth: 1,
                        paddingVertical: 10,
                        paddingHorizontal: 0,
                        colorBtn: const Color(0xFF3575B0),
                        onTap: () {
                          context.push(AuthenticationRoutes.roles);
                        },
                      ),
                    ],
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