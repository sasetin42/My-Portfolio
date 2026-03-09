import 'package:flutter/material.dart';
import 'package:starry_app/features/authentication/ui/widgets/auth_textfield.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/components/buttons/buttons.dart';
import 'package:starry_app/core/utils/text.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _newPassController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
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
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 32),
                const HeadingTextUtil(
                  text: 'Enter OTP code',
                  fontWeight: FontWeight.w700,
                ),
                const SizedBox(height: 32),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 280,
                      child: BodyTextUtil(
                        text:
                            'Check your email for a verification code to proceed with resetting your password.',
                        textAlignment: TextAlign.center,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                const SizedBox(height: 32),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      AuthTextField(
                        hintText: "Enter Code",
                        filledColor: AppColors.greyFilledColor,
                        controller: _codeController,
                        validator: (value) {
                          return null;
                        },
                        prefixIcon: Icons.privacy_tip,
                      ),
                      const SizedBox(height: 12),
                      AuthTextField(
                        hintText: "New password",
                        filledColor: AppColors.greyFilledColor,
                        controller: _newPassController,
                        validator: (value) {
                          return null;
                        },
                        prefixIcon: Icons.mail_lock_rounded,
                        enableObscureText: true,
                      ),
                      const SizedBox(height: 12),
                      AuthTextField(
                        hintText: "Confirm password",
                        filledColor: AppColors.greyFilledColor,
                        controller: _confirmPassController,
                        validator: (value) {
                          return null;
                        },
                        prefixIcon: Icons.mail_lock_rounded,
                        enableObscureText: true,
                      ),
                      const SizedBox(height: 32),
                      BtnPrimaryUtil(
                        paddingVertical: 12,
                        borderRadius: 10,
                        fontWeight: FontWeight.w700,
                        sizeFont: 18,
                        onTap: () {},
                        txtButton: 'Confirm',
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
