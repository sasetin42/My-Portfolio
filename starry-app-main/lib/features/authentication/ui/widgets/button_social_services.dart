import 'package:flutter/material.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/utils/text.dart';

class ButtonSocialServices extends StatelessWidget {
  const ButtonSocialServices({
    super.key,
    this.icon,
    this.btnText,
    this.iconColor,
    this.isGoogle,
    this.colorBtn,
    required this.onTap,
  });
  final IconData? icon;
  final String? btnText;
  final Color? iconColor;
  final bool? isGoogle;
  final Color? colorBtn;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: colorBtn ?? Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          child: Stack(
            alignment: Alignment.center,
            children: [
              (isGoogle ?? false)
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2.0),
                          child: SizedBox(
                            height: 30,
                            width: 36,
                            child: Image.asset(
                              AssetsImage.googleIcon,
                              width: 28,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          icon ?? Icons.apple,
                          size: 38,
                          color: iconColor ?? AppColors.black,
                        ),
                      ],
                    ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    btnText ?? 'Log In with Apple',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum AuthServiceOptions { google, apple, facebook }

class LoginOptions extends StatelessWidget {
  const LoginOptions({
    super.key,

    this.colorBtn,

    required this.onTap,
    this.options = AuthServiceOptions.google,
    this.isSignup,
  });

  final Color? colorBtn;
  final bool? isSignup;
  final VoidCallback onTap;
  final AuthServiceOptions options;

  @override
  Widget build(BuildContext context) {
    Widget iconButton() {
      if (options == AuthServiceOptions.google) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 2.0),
          child: SizedBox(
            height: 30,
            width: 36,
            child: Image.asset(AssetsImage.googleIcon, width: 28),
          ),
        );
      } else if (options == AuthServiceOptions.apple) {
        return const Icon(Icons.apple, size: 38, color: AppColors.black);
      } else if (options == AuthServiceOptions.facebook) {
        return const Icon(Icons.facebook, size: 38, color: Color(0xFF4267B2));
      }

      return const SizedBox.shrink();
    }

    String labelButton() {
      if (options == AuthServiceOptions.google) {
        return 'Google';
      } else if (options == AuthServiceOptions.apple) {
        return 'Apple';
      } else if (options == AuthServiceOptions.facebook) {
        return 'Facebook';
      }
      return '';
    }

    return Material(
      color: colorBtn ?? Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(width: 1, color: Colors.grey.shade100),
      ),

      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [iconButton()],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  LabelTextUtil(
                    text: (isSignup ?? false)
                        ? 'Sign Up with ${labelButton()}'
                        : 'Login with ${labelButton()}',
                    fontWeight: FontWeight.normal,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ButtonSocialServices1 extends StatelessWidget {
  const ButtonSocialServices1({
    super.key,
    this.icon,
    this.btnText,
    this.iconColor,
    this.isGoogle,
  });
  final IconData? icon;
  final String? btnText;
  final Color? iconColor;
  final bool? isGoogle;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        splashColor: Colors.transparent, // removes ripple
        highlightColor: Colors.transparent, // removes pressed color
        borderRadius: BorderRadius.circular(8),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              (isGoogle ?? false)
                  ? SizedBox(
                      height: 50,
                      child: Image.asset(AssetsImage.googleIcon, width: 38),
                    )
                  : Icon(
                      icon ?? Icons.apple,
                      size: 50,
                      color: iconColor ?? Colors.black,
                    ),
              Text(
                btnText ?? 'Apple',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
