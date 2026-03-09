import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/core/components/image_util.dart';
import 'package:starry_app/core/utils/text.dart';

class WelcomeScreenBloc extends StatelessWidget {
  const WelcomeScreenBloc({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: GestureDetector(
          behavior:
              HitTestBehavior.opaque, // makes sure even empty areas detect taps
          onTap: ()  {
            context.pushReplacementNamed('uploadAvatar');
          },
          child: SizedBox.expand(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const ImgUtil(assetString: AssetsImage.paperPlane),
                      Image.asset(AssetsImage.logoBlackRow),
                      const SizedBox(height: 60),
                      const HeadingTextUtil(
                        text: 'Welcome to Starry Catch!',
                        customFontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                      const SizedBox(height: 16),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: BodyTextUtil(
                                text:
                                    'Your account has been created successfully. Let’s begin your learning journey.',
                                textAlignment: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
