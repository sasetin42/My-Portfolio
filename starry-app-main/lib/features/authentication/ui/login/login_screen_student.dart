import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/app_state/bloc/bloc/authentication_bloc.dart';
// import 'package:logging/logging.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/dependencies/dependencies_dev.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/features/authentication/ui/widgets/button_social_services.dart';
import 'package:starry_app/features/authentication/ui/login/bloc/login_bloc.dart';
import 'package:starry_app/features/authentication/ui/widgets/text_field_auth.dart';
import 'package:starry_app/core/components/error_container.dart';
import 'package:starry_app/core/components/dialogs/dialog_service.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';

class LoginScreenStudent extends StatefulWidget {
  const LoginScreenStudent({super.key});

  @override
  State<LoginScreenStudent> createState() => _LoginScreenStudentState();
}

class _LoginScreenStudentState extends State<LoginScreenStudent> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _usernameFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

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

  void _handleLogin(BuildContext context) {
    _passwordFocusNode.unfocus();
    _usernameFocusNode.unfocus();
    if (_formKey.currentState!.validate()) {
      context.read<LoginBloc>().add(
        LoginEvent.requested(
          email: _emailController.text,
          password: _passwordController.text,
        ),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _usernameFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getit<LoginBloc>(),
      child: Builder(
        builder: (context) {
          return BlocListener<LoginBloc, LoginState>(
            listenWhen: (previous, current) =>
                previous.loginStatus != current.loginStatus,
            listener: (context, state) async {
              if (state.loginStatus == LoginOperationStatus.success) {
                await DialogService().closeLoadingDialog();
                await DialogService().showSuccessDialog(
                  onFinished: () {
                    context.read<AuthenticationBloc>().add(
                      AuthenticationEvent.userLoggedIn(
                        token: state.authToken!,
                        userType: state.userType,
                      ),
                    );
                    // context.read<UserBloc>()
                  },
                );
              } else if (state.loginStatus == LoginOperationStatus.loading) {
                DialogService().showLoadingDialog();
              } else if (state.loginStatus == LoginOperationStatus.failure) {
                await DialogService().closeLoadingDialog();
              }
            },
            child: Scaffold(
              body: SafeArea(
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(child: _titleSection()),
                    SliverList(
                      delegate: SliverChildListDelegate([
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Dimension.paddingHorizontal,
                          ),
                          color: Colors.white,
                          child: Column(
                            children: [
                              const SizedBox(width: 0.0, height: 10),
                              // loginTab(context),
                              // const SizedBox(width: 0.0, height: 32),
                              Form(
                                key: _formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextFieldAuth(
                                      hintText: 'Email',
                                      controller: _emailController,
                                      validator: _validateEmail,
                                      focusNode: _usernameFocusNode,
                                      onChanged: (email) =>
                                          context.read<LoginBloc>().add(
                                            LoginEvent.formFieldChanged(
                                              email: email,
                                            ),
                                          ),
                                    ),
                                    const SizedBox(height: 16),
                                    TextFieldAuth(
                                      hintText: 'Password',
                                      controller: _passwordController,
                                      validator: _validatePassword,

                                      focusNode: _passwordFocusNode,
                                      prefixIcon: Icons.lock_outline_rounded,
                                      enableObscureText: true,
                                      onChanged: (password) =>
                                          context.read<LoginBloc>().add(
                                            LoginEvent.formFieldChanged(
                                              password: password,
                                            ),
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  ComponentButtonScale(
                                    onTap: () {},
                                    disableOpacity: true,
                                    child: const LabelTextUtil(
                                      text: 'Forgot Password?',
                                      textColor: Colors.grey,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              BlocBuilder<LoginBloc, LoginState>(
                                builder: (context, state) {
                                  if (state.loginStatus ==
                                      LoginOperationStatus.failure) {
                                    return ErrorContainer(
                                      message:
                                          state.errorMessage ??
                                          'Something went wrong',
                                    );
                                  }
                                  return const SizedBox.shrink();
                                },
                              ),
                              const SizedBox(height: 32),

                              BlocBuilder<LoginBloc, LoginState>(
                                builder: (context, state) {
                                  return ComponentButtonScale(
                                    onTap:
                                        state.loginStatus ==
                                            LoginOperationStatus.loading
                                        ? () {}
                                        : () {
                                            _handleLogin(context);
                                          },
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 16,
                                            ),
                                            decoration: BoxDecoration(
                                              color:
                                                  state.loginStatus ==
                                                      LoginOperationStatus
                                                          .loading
                                                  ? const Color(
                                                      0xFF3574B0,
                                                    ).withAlpha(180)
                                                  : const Color(0xFF3574B0),
                                              borderRadius:
                                                  BorderRadius.circular(100),
                                            ),
                                            child: const Center(
                                              child: LabelTextUtil(
                                                text: 'Login',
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
                                options: AuthServiceOptions.google,
                              ),
                              const SizedBox(height: 8),
                              LoginOptions(
                                onTap: () {},
                                options: AuthServiceOptions.facebook,
                              ),
                              const SizedBox(height: 8),
                              LoginOptions(
                                onTap: () {},
                                options: AuthServiceOptions.apple,
                              ),
                              const SizedBox(height: 32),
                            ],
                          ),
                        ),
                      ]),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Container loginTab(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        children: [
          Expanded(
            child: ComponentButtonScale(
              onTap: () {
                context.push(AuthenticationRoutes.signup);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Center(
                  child: LabelTextUtil(
                    text: 'Sign Up',
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ComponentButtonScale(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Center(child: LabelTextUtil(text: 'Login')),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Stack _titleSection() {
    return Stack(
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
                    text: 'Login to \nyour Account',
                    fontWeight: FontWeight.bold,
                    textAlignment: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 0.0, height: 16),
            const BodyTextUtil(text: 'Please enter your details'),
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
            text: 'Or Login With',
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
