import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/features/authentication/ui/widgets/otp_textfield_signup.dart';
import 'package:starry_app/features/authentication/ui/widgets/resend_code_widget.dart';
import 'package:starry_app/features/authentication/ui/widgets/circle_progress_bar.dart';
import 'package:starry_app/features/authentication/ui/signup/bloc/signup_bloc.dart';
import 'package:starry_app/features/authentication/ui/widgets/util_snack_bar.dart';
import 'package:starry_app/core/components/error_container.dart';
import 'package:starry_app/core/components/dialogs/dialog_service.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/text.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.email});

  final String email;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  String _otp = '';

  late final GlobalKey<ResendCodeWidgetState> _resendKey;

  @override
  void initState() {
    super.initState();
    _resendKey = GlobalKey<ResendCodeWidgetState>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _resendKey.currentState?.startCountdown();
    });
  }

  void _handleVerifyOtp(BuildContext context) {
    context.read<SignupBloc>().add(
      SignupEvent.otpVerify(email: widget.email, otp: _otp),
    );
  }

  void _onResendOtp(BuildContext context) {
    context.read<SignupBloc>().add(
      SignupEvent.otpResendRequested(email: widget.email),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        //for navigation
        BlocListener<SignupBloc, SignupState>(
          listenWhen: (previous, current) {
            return previous.verifyOtpStatus != current.verifyOtpStatus;
          },
          listener: (context, state) async {
            if (state.verifyOtpStatus == OperationStatus.success) {
              context.read<SignupBloc>().add(
                const SignupEvent.resetFlowStatus(
                  flowToReset: SignupFlow.otpVerify,
                ),
              );
              await DialogService().closeLoadingDialog();
              await DialogService().showSuccessDialog(
                onFinished: () {
                  appLogger.i('navigate to the next screen');
                  context.pushReplacementNamed(
                    'setupAccount',
                    pathParameters: {'email': widget.email},
                  );
                },
              );
            } else if (state.isVerifyOtpLoading) {
              DialogService().showLoadingDialog();
            } else if (state.verifyOtpStatus == OperationStatus.failure) {
              await DialogService().closeLoadingDialog();
            }
          },
        ),
      ],

      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              title: TitleTextUtil(text: 'Email Verification'),
              automaticallyImplyLeading: true,
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
            ),
            SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 20),
                SizedBox(
                  width: 200,
                  height: 200, // <- add height
                  child: Image.asset(
                    AssetsImage.emailVerification,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 30),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [TitleTextUtil(text: 'Verify OTP')],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          children: [
                            const BodyTextUtil(
                              text: 'Please Enter the 6 Digit Code Sent to ',
                            ),
                            BodyTextUtil(
                              text: widget.email,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),
                OTPTextFieldSignup(
                  length: 6,
                  onChanged: (code) {
                    setState(() {
                      _otp = code;
                    });
                    context.read<SignupBloc>().add(
                      const SignupEvent.otpTextFieldChanged(),
                    );
                  },
                  onCompleted: (code) {
                    appLogger.i('Code entered: $code');

                    setState(() {
                      _otp = code;
                    });
                  },
                ),

                const SizedBox(height: 16),
                BlocBuilder<SignupBloc, SignupState>(
                  buildWhen: (previous, current) {
                    // only listen to "action" states
                    return current.currentFlow == SignupFlow.otpVerify;
                  },
                  builder: (context, state) {
                    bool isError =
                        state.verifyOtpStatus == OperationStatus.failure;

                    return isError
                        ? Padding(
                            padding: const EdgeInsets.only(
                              top: 10.0,
                              left: 20,
                              right: 20,
                            ),
                            child: ErrorContainer(message: state.errorMessage!),
                          )
                        : const SizedBox.shrink();
                  },
                ),
                const SizedBox(height: 40),

                Stack(
                  alignment: Alignment.center,
                  children: [
                    // Always show the countdown widget
                    ResendCodeWidget(
                      key: _resendKey,
                      cooldownSeconds: 60,
                      onResend: () => _onResendOtp(context),
                    ),

                    Positioned.fill(
                      child: BlocConsumer<SignupBloc, SignupState>(
                        listener: (context, state) {
                          if (state.requestResendOtpStatus ==
                              OperationStatus.success) {
                            _resendKey.currentState?.startCountdown();
                            SnackBarUtil.showSuccess(
                              context,
                              "OTP sent successfully!",
                            );
                          }
                          if (state.requestResendOtpStatus ==
                              OperationStatus.failure) {
                            SnackBarUtil.showError(
                              context,
                              "Failed to send OTP.",
                            );
                          }
                        },
                        buildWhen: (previous, current) {
                          // only listen to "action" states
                          return current.currentFlow == SignupFlow.otpVerify;
                        },
                        builder: (context, state) {
                          final isLoading = state.isRequestResendLoading;
                          return isLoading
                              ? const ColoredBox(
                                  color: Colors.white,
                                  child: Center(
                                    child: UtilCircleProgressBar(
                                      width: 24,
                                      strokeWidth: 2,
                                      color: Colors.blue,
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink();
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                BlocBuilder<SignupBloc, SignupState>(
                  buildWhen: (previous, current) {
                    // only listen to "action" states
                    return current.currentFlow == SignupFlow.otpVerify;
                  },
                  builder: (context, state) {
                    return ComponentButtonScale(
                      onTap: state.isVerifyOtpLoading
                          ? () {
                              appLogger.i('Wait the operation to finished');
                            }
                          : () {
                              if (_otp.length == 6) {
                                appLogger.i(
                                  'button verify clicked with OTP: $_otp',
                                );
                                _handleVerifyOtp(context);
                              } else {
                                appLogger.i('OTP not complete');
                              }
                            },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF3574B0),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Center(
                                  child: LabelTextUtil(
                                    text: 'Verify',
                                    customFontSize: 16,
                                    textColor: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
