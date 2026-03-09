import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/features/authentication/ui/widgets/auth_textfield.dart';
import 'package:starry_app/features/authentication/ui/widgets/drop_down_birthday.dart';
import 'package:starry_app/features/authentication/ui/widgets/radio_button_gender.dart';
import 'package:starry_app/features/authentication/ui/widgets/circle_progress_bar.dart';
import 'package:starry_app/features/authentication/ui/signup/bloc/signup_bloc.dart';
import 'package:starry_app/core/components/dialogs/dialog_service.dart';
import 'package:starry_app/core/components/buttons/buttons.dart';
import 'package:starry_app/core/utils/text.dart';

class SetupAccountScreenBloc extends StatefulWidget {
  const SetupAccountScreenBloc({super.key, required this.email});

  final String email;

  @override
  State<SetupAccountScreenBloc> createState() => _SetupAccountScreenBlocState();
}

class _SetupAccountScreenBlocState extends State<SetupAccountScreenBloc> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstnameController = TextEditingController();
  final TextEditingController _lastnameController = TextEditingController();
  final FocusNode _firstNameFocusNode = FocusNode();
  final FocusNode _lastNameFocusNode = FocusNode();
  final TextEditingController _countryCodeController = TextEditingController(
    text: '-',
  );

  String? _validateFirsName(String? value) {
    if (value == null || value.isEmpty) {
      return 'First name is required';
    }
    return null;
  }

  String? _validateLastName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Last name is required';
    }
    return null;
  }

  void _handleCreateButton() {
    if (_formKey.currentState!.validate()) {
      context.read<SignupBloc>().add(const SignupEvent.setupAccount());
    }
  }

  @override
  void dispose() {
    _firstnameController.dispose();
    _lastNameFocusNode.dispose();
    _lastnameController.dispose();
    _firstNameFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const monthItems = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];

    final dayItems = List.generate(31, (i) => i + 1);
    final yearItems = List.generate(100, (i) => DateTime.now().year - i);

    return BlocListener<SignupBloc, SignupState>(
      listenWhen: (previous, current) {
        return previous.setupAccountStatus != current.setupAccountStatus;
      },
      listener: (context, state) async {
        if (state.isSetupAccountLoading) {
          DialogService().showLoadingDialog();
        } else if (state.setupAccountStatus == OperationStatus.success) {
          await DialogService().closeLoadingDialog();
          await DialogService().showSuccessDialog(
            onFinished: () {
              context.read<SignupBloc>().add(
                const SignupEvent.resetFlowStatus(
                  flowToReset: SignupFlow.setupAccount,
                ),
              );
              context.pushReplacementNamed('welcome');
            },
          );
        } else if (state.setupAccountStatus == OperationStatus.failure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('${state.errorMessage}')));
        }
      },
      child: PopScope(
        canPop: false,
        child: Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 48),
                  const HeadingTextUtil(
                    text: 'Set Up Account',
                    size: HeadingSize.large,
                    // customFontSize: 20,
                  ),
                  const SizedBox(height: 32),
                  Container(
                    decoration: const BoxDecoration(color: Color(0xFFFFFFFF)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            buildFirstAndLastName(context),
                            const SizedBox(height: 16),
                            _buildBirthDate(
                              monthItems,
                              context,
                              dayItems,
                              yearItems,
                            ),
                            const SizedBox(height: 16),
                            _buildGender(),
                            const SizedBox(height: 16),
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: LabelTextUtil(text: "Country"),
                            ),
                            const SizedBox(height: 6),
                            _buildCountry(),
                            const SizedBox(height: 16),
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: LabelTextUtil(text: "Email"),
                            ),
                            const SizedBox(height: 6),
                            buildEmail(),
                            const SizedBox(height: 16),
                            buildCheckBox(context),
                            const SizedBox(height: 30),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 30,
                                horizontal: 40,
                              ),
                              child: BlocBuilder<SignupBloc, SignupState>(
                                buildWhen: (prev, curr) {
                                  return curr.currentFlow ==
                                      SignupFlow.setupAccount;
                                },
                                builder: (context, state) {
                                  // final bool isValid = state.isFormValid;

                                  return
                                  // AbsorbPointer(
                                  //   absorbing: !isValid,
                                  //   child:
                                  state.isSetupAccountLoading
                                      ? const UtilCircleProgressBar(
                                          color: Colors.blue,
                                        )
                                      : BtnPrimaryUtil(
                                          txtButton: "Continue",
                                          borderRadius: 10,
                                          paddingVertical: 12,

                                          // colorBtn: isValid
                                          //     ? null
                                          //     : AppColors.disableblueBtn,
                                          onTap: () => _handleCreateButton(),
                                        );
                                },
                              ),
                            ),
                            const SizedBox(height: 14),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Row buildEmail() {
    return Row(
      children: [
        Expanded(
          child: BlocBuilder<SignupBloc, SignupState>(
            builder: (context, state) {
              final email = state.email;

              return AuthTextField(
                controller: TextEditingController(text: email),
                // initialValue: user.email ?? '',
                disablePrefix: true,
                validator: _validateLastName,
                filledColor: const Color(0xFFF5F5F5),
                widthPrefixConstraints: 10,
                enable: false,
                hintText: 'Email',
              );
            },
          ),
        ),
      ],
    );
  }

  Row buildCheckBox(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocBuilder<SignupBloc, SignupState>(
          builder: (context, state) {
            final bool isChecked = state.isTermsAccepted ?? false;
            return Checkbox(
              value: isChecked,
              onChanged: (value) {
                if (value == null) return;
                context.read<SignupBloc>().add(
                  SignupEvent.formFieldChanged(isTermsAccepted: value),
                );
              },
              materialTapTargetSize:
                  MaterialTapTargetSize.shrinkWrap, // removes extra tap padding
              visualDensity: VisualDensity.compact, // reduces outer space
            );
          },
        ),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 3.0),
            child: termsAndConditionLabel(context),
          ),
        ),
      ],
    );
  }

  Row buildFirstAndLastName(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: BlocBuilder<SignupBloc, SignupState>(
            builder: (context, state) {
              return AuthTextField(
                controller: _firstnameController,
                validator: _validateFirsName,
                disablePrefix: true,
                filledColor: const Color(0xFFF5F5F5),
                widthPrefixConstraints: 10,
                hintText: 'First Name',
                onChanged: (firstName) {
                  context.read<SignupBloc>().add(
                    SignupEvent.formFieldChanged(firstName: firstName),
                  );
                },
              );
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: AuthTextField(
            controller: _lastnameController,
            disablePrefix: true,
            validator: _validateLastName,
            filledColor: const Color(0xFFF5F5F5),
            widthPrefixConstraints: 10,
            hintText: 'Last Name',
            onChanged: (lastName) {
              context.read<SignupBloc>().add(
                SignupEvent.formFieldChanged(lastName: lastName),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBirthDate(
    List<String> monthItems,
    BuildContext context,
    List<int> dayItems,
    List<int> yearItems,
  ) {
    return BlocBuilder<SignupBloc, SignupState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const LabelTextUtil(text: "Birthday"),
            const SizedBox(height: 6),
            Row(
              children: [
                // Month Dropdown
                Expanded(
                  child: DropdownButtonUtility(
                    hintText: 'Month',
                    items: monthItems.asMap().entries.map((month) {
                      return DropdownMenuItem(
                        value: month.key + 1,
                        alignment: Alignment.centerLeft,
                        child: Text(month.value),
                      );
                    }).toList(),
                    onChanged: (month) {
                      if (month != null) {
                        context.read<SignupBloc>().add(
                          SignupEvent.formFieldChanged(birthMonth: month),
                        );
                      }
                    },
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 100,
                  child: DropdownButtonUtility(
                    hintText: 'Day',
                    items: dayItems
                        .map(
                          (day) =>
                              DropdownMenuItem(value: day, child: Text('$day')),
                        )
                        .toList(),
                    onChanged: (day) {
                      if (day != null) {
                        context.read<SignupBloc>().add(
                          SignupEvent.formFieldChanged(birthDay: day),
                        );
                      }
                    },
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 100,
                  child: DropdownButtonUtility(
                    hintText: 'Year',
                    items: yearItems
                        .map(
                          (year) => DropdownMenuItem(
                            value: year,
                            child: Text(year.toString()),
                          ),
                        )
                        .toList(),
                    onChanged: (year) {
                      if (year != null) {
                        context.read<SignupBloc>().add(
                          SignupEvent.formFieldChanged(birthYear: year),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  BlocBuilder<SignupBloc, SignupState> _buildGender() {
    return BlocBuilder<SignupBloc, SignupState>(
      builder: (context, state) {
        // Convert BLoC String to UI Enum
        Gender? currentSelectedGender;
        if (state.gender == 'male') currentSelectedGender = Gender.male;
        if (state.gender == 'female') currentSelectedGender = Gender.female;

        return RadioButtonGender(
          selectedGender: currentSelectedGender,
          onChanged: (newGender) {
            context.read<SignupBloc>().add(
              SignupEvent.formFieldChanged(gender: newGender.name),
            );
          },
        );
      },
    );
  }

  BlocBuilder<SignupBloc, SignupState> _buildCountry() {
    return BlocBuilder<SignupBloc, SignupState>(
      builder: (context, state) {
        final selectedCountry = state.country;

        return CountryCodePicker(
          alignLeft: true,
          showCountryOnly: true,
          showOnlyCountryWhenClosed: true,
          margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),

          // ✅ null at first means no selection
          initialSelection: selectedCountry,

          dialogItemPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
          boxDecoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),

          // 🔑 When user picks a country, update Bloc
          onChanged: (country) {
            _countryCodeController.text = country.dialCode!;
            context.read<SignupBloc>().add(
              SignupEvent.formFieldChanged(country: country.name),
            );
          },

          builder: (country) => Row(
            children: [
              Expanded(
                child: Material(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(10),
                  child: InkWell(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // ✅ Only show flag if a country is selected
                          selectedCountry != null && country != null
                              ? Row(
                                  children: [
                                    Image.asset(
                                      country.flagUri ?? '',
                                      package: 'country_code_picker',
                                      width: 28,
                                    ),
                                    const SizedBox(width: 8),
                                    HeadingTextUtil(
                                      text:
                                          country.name ?? "Choose your country",
                                      customFontSize: 16,
                                    ),
                                  ],
                                )
                              : const HeadingTextUtil(
                                  text: "Choose your country",
                                  customFontSize: 16,
                                ),
                          const Icon(Icons.keyboard_arrow_down_rounded),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Text termsAndConditionLabel(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: "By signing up, you agree to our ",
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),

        children: [
          TextSpan(
            text: "Terms & Conditions",
            style: TextStyle(
              color: Theme.of(context).colorScheme.secondary,
              fontWeight: FontWeight.w600,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                context.pushNamed('termsAndCondition');
              },
          ),
          const TextSpan(text: " and "),
          TextSpan(
            text: "Privacy Policy",
            style: TextStyle(
              color: Theme.of(context).colorScheme.secondary,
              fontWeight: FontWeight.w600,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                context.pushNamed('termsAndCondition');
              },
          ),
          const TextSpan(
            text:
                ". You may also receive learning updates or notifications via Email, which you can opt out of anytime.",
          ),
        ],
      ),
      textAlign: TextAlign.start,
    );
  }
}
