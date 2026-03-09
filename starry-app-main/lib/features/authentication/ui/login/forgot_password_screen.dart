import 'package:flutter/material.dart';
import 'package:starry_app/features/authentication/ui/widgets/auth_textfield.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/components/buttons/buttons.dart';
import 'package:starry_app/core/utils/text.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key,});


  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Theme.of(context).colorScheme.inverseSurface,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(
            Icons.arrow_back_rounded,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 32),
              const HeadingTextUtil(
                text: 'Forgot Password',
                fontWeight: FontWeight.w700,
              ),
              const SizedBox(height: 32),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 256,
                    child: BodyTextUtil(
                      text:
                          'Enter your email and we will send you a code to reset your password.',
                      textAlignment: TextAlign.center,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const SizedBox(height: 32),
              AuthTextField(
                hintText: "Email address",
                filledColor: AppColors.greyFilledColor,
                controller: _emailController,
                validator: (value) {
                  return null;
                },
                prefixIcon: Icons.email_rounded,
              ),
              const SizedBox(height: 20),
              BtnPrimaryUtil(
                paddingVertical: 12,
                borderRadius: 10,
                fontWeight: FontWeight.w700,
                sizeFont: 18,
                onTap: () {
                  // widget.viewmodel.forgotPassword.execute(_emailController.value.text);
                },
                txtButton: 'Reset Password',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
