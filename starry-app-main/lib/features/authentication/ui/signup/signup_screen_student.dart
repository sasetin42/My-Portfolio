import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/features/authentication/ui/widgets/button_social_services.dart';
import 'package:starry_app/features/authentication/ui/widgets/text_field_auth.dart';
import 'package:starry_app/features/authentication/ui/signup/bloc/signup_bloc.dart';
import 'package:starry_app/core/components/error_container.dart';
import 'package:starry_app/core/components/dialogs/dialog_service.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';

class SignupScreenStudent extends StatefulWidget {
  const SignupScreenStudent({super.key});

  @override
  State<SignupScreenStudent> createState() => _SignupScreenStudentState();
}

class _SignupScreenStudentState extends State<SignupScreenStudent> {
  final _signupKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  final FocusNode _confirmPasswordFocusNode = FocusNode();

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!value.contains('@')) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    } else if (value != _passwordController.value.text) {
      return 'Incorrect Password';
    }
    return null;
  }

  void _handleSignup(BuildContext context) {
    _passwordFocusNode.unfocus();
    _confirmPasswordFocusNode.unfocus();
    _emailFocusNode.unfocus();
    if (_signupKey.currentState!.validate()) {
      context.read<SignupBloc>().add(
        SignupEvent.createAccount(
          _emailController.text,
          _passwordController.text,
        ),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _confirmPasswordController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<SignupBloc, SignupState>(
          listenWhen: (previous, current) {
            return previous.createAccountStatus !=
                    current.createAccountStatus ||
                previous.isCreateAccountLoading !=
                    current.isCreateAccountLoading;
          },
          listener: (context, state) async {
            if (state.isCreateAccountLoading) {
              // await DialogService.showLoadingGlobalDialog();
              DialogService().showLoadingDialog();
              debugPrint("loading dialog showing");
            } else if (state.createAccountStatus == OperationStatus.success) {
              context.read<SignupBloc>().add(
                const SignupEvent.resetFlowStatus(
                  flowToReset: SignupFlow.createAccount,
                ),
              );
              await DialogService().closeLoadingDialog(
                onClose: () => context.pushNamed(
                  'verifyOtp',
                  pathParameters: {'email': _emailController.text},
                ),
              );
              debugPrint("success create account");
            } else if (state.createAccountStatus == OperationStatus.failure) {
              
              await DialogService().closeLoadingDialog();
            }
          },
        ),
      ],

      child: buildContent(),
    );
  }

  Scaffold buildContent() {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            buildTitleSection(),
            SliverList(
              delegate: SliverChildListDelegate([
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Dimension.paddingHorizontal,
                  ),
                  color: Colors.white,
                  child: Form(
                    key: _signupKey,
                    child: Column(
                      children: [
                        const SizedBox(width: 0.0, height: 10),
                        TextFieldAuth(
                          hintText: 'Email',
                          controller: _emailController,
                          focusNode: _emailFocusNode,
                          onChanged: (value) {
                            context.read<SignupBloc>().add(const SignupEvent.createAccountTextFieldChanged());
                          },
                          validator: _validateEmail,
                        ),
                        const SizedBox(height: 16),
                        TextFieldAuth(
                          hintText: 'Password',
                          prefixIcon: Icons.lock_outline_rounded,
                          controller: _passwordController,
                          focusNode: _passwordFocusNode,
                          enableObscureText: true,
                          onChanged: (value) {
                            context.read<SignupBloc>().add(const SignupEvent.createAccountTextFieldChanged());
                          },
                          validator: _validatePassword,
                        ),
                        const SizedBox(height: 16),
                        TextFieldAuth(
                          hintText: 'Confirm Password',
                          prefixIcon: Icons.lock_outline_rounded,
                          controller: _confirmPasswordController,
                          enableObscureText: true,
                          focusNode: _confirmPasswordFocusNode,
                          onChanged: (value) {
                            context.read<SignupBloc>().add(const SignupEvent.createAccountTextFieldChanged());
                          },
                          validator: _validateConfirmPassword,
                        ),
                        const SizedBox(height: 16),
                        BlocBuilder<SignupBloc, SignupState>(
                          builder: (context, state) {
                            bool isError =
                                state.createAccountStatus ==
                                OperationStatus.failure;

                            return isError
                                ? ErrorContainer(message: state.errorMessage!)
                                : const SizedBox.shrink();
                          },
                        ),

                        const SizedBox(height: 32),
                        BlocBuilder<SignupBloc, SignupState>(
                          builder: (context, state) {
                            return ComponentButtonScale(
                              onTap:
                                  state.createAccountStatus ==
                                      OperationStatus.loading
                                  ? () {}
                                  : () {
                                      _handleSignup(context);
                                    },
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF3574B0),
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                      ),
                                      child: const Center(
                                        child:  LabelTextUtil(
                                                text: 'Sign Up',
                                                textColor: Colors.white,
                                              ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 48),
                        _orLoginWith(),
                        const SizedBox(height: 32),
                        LoginOptions(
                          onTap: () {},
                          isSignup: true,
                          options: AuthServiceOptions.google,
                        ),
                        const SizedBox(height: 8),
                        LoginOptions(
                          onTap: () {},
                          isSignup: true,
                          options: AuthServiceOptions.facebook,
                        ),
                        const SizedBox(height: 8),
                        LoginOptions(
                          onTap: () {},
                          isSignup: true,
                          options: AuthServiceOptions.apple,
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  SliverToBoxAdapter buildTitleSection() {
    return SliverToBoxAdapter(
      child: Stack(
        children: [
          Positioned(
            right: -200,
            top: -150,
            width: 500,
            height: 500,
            child: Image.asset(AssetsDecoration.blurOrnament),
          ),
          Positioned(
            left: -260,
            bottom: -150,
            width: 500,
            height: 500,
            child: Image.asset(AssetsDecoration.blurOrnament),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Image.asset(AssetsDecoration.bgAccount, fit: BoxFit.cover),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppBar(
                automaticallyImplyLeading: true,
                backgroundColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
              ),
              const SizedBox(width: 0.0, height: 30),
              const Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: Dimension.paddingHorizontal,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DisplayTextUtil(
                      text: '''Let’s Create \nYour Account!''',
                      fontWeight: FontWeight.bold,
                      textAlignment: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 0.0, height: 16),
              const BodyTextUtil(
                text:
                    '''Welcome! Let's get started by \ncreating your account.''',
                textAlignment: TextAlign.center,
              ),
              const SizedBox(width: 0.0, height: 40),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),

                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Row _orLoginWith() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: LabelTextUtil(
            text: 'Or Sign Up With',
            fontWeight: FontWeight.normal,
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }
}
