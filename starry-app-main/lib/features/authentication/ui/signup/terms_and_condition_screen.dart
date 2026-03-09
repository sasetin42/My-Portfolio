import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:starry_app/features/authentication/ui/signup/bloc/signup_bloc.dart';
import 'package:starry_app/core/components/buttons/buttons.dart';

class TermsAndConditionScreenBloc extends StatelessWidget {
  const TermsAndConditionScreenBloc({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: true),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Center(
                  child: Text(
                    'Terms & Conditions',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 22,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  '''These Terms and Conditions (“Terms”) govern the use of services, courses, and materials provided by Starry Catch Learning (“we,” “us,” or “our”). By enrolling in a course, accessing our website, or participating in any Starry Catch Learning program, you (“Student,” “Parent/Guardian,” or “User”) agree to comply with and be bound by these Terms.''',
                  textAlign: TextAlign.justify,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 28),
                Text(
                  '1. Enrollment and Registration',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '''1.1. Students must complete the registration process truthfully and accurately.\n1.2. For minors, a parent or legal guardian must complete the enrollment and shall be considered the contracting party.\n1.3. Starry Catch Learning reserves the right to refuse or cancel enrollment at its sole discretion.''',
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 28),
                Text(
                  '2. Fees, Payments, and Refunds',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '''2.1. Tuition fees must be paid in full prior to the commencement of classes unless otherwise agreed in writing.\n2.2. Accepted payment methods will be communicated upon registration.\n2.3. All payments are non-refundable except under the following conditions:''',
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                Text(
                  '''• Class cancellation by Starry Catch Learning.''',
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                Text(
                  '''• Withdrawal due to verified medical reasons, subject to approval.''',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.justify,
                ),
                Text(
                  '''2.4. Missed sessions by the Student are non-refundable and non-transferable.''',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 28),
                Text(
                  '3. Attendance and Conduct',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '''3.1. Students are expected to attend classes regularly and punctually.\n3.2. Starry Catch Learning upholds a safe and respectful learning environment.Any form of misconduct, including harassment, disruptive behavior, or academic dishonesty, may result in disciplinary action up to and including dismissal without refund.\n3.3. Students must comply with all rules and policies communicated by the instructors.''',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 28),
                Text(
                  '4. Learning Materials and Intellectual Property',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '''4.1. All course materials, including but not limited to handouts, recordings, slides, and digital resources, remain the intellectual property of Starry Catch Learning unless otherwise stated.\n4.2. Students are granted a limited, non-transferable license to use materials strictly for personal learning purposes.\n4.3. Unauthorized reproduction, distribution, or sale of materials is strictly prohibited and may result in legal action.''',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 28),
                Text(
                  '5. Online Learning and Technology',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '''5.1. Students attending online classes are responsible for securing their own internet connection, devices, and software.\n5.2. Starry Catch Learning shall not be liable for disruptions caused by technical issues outside its reasonable control.\n5.3. Recording of online sessions by Students is prohibited unless prior written consent is obtained.''',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 28),
                Text(
                  '6. Privacy and Data Protection',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '''6.1. Starry Catch Learning collects and processes personal data solely for educational, administrative, and communication purposes.\n6.2. Personal data will not be disclosed to third parties without prior consent, except as required by law.\n6.3. Starry Catch Learning complies with applicable data protection and privacy laws.''',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 28),
                Text(
                  '7. Limitation of Liability',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '''7.1. Starry Catch Learning will provide its services with reasonable skill and care but does not warrant that learning outcomes are guaranteed.\n7.2. To the fullest extent permitted by law, Starry Catch Learning shall not be held liable for any direct, indirect, or consequential damages arising from participation in its programs.''',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 28),
                Text(
                  '8. Amendments',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '''8.1. Starry Catch Learning reserves the right to amend these Terms at any time.\n8.2. Updated Terms will be communicated to Students and Parents/Guardians and shall take effect upon publication.''',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 40),
                Text(
                  '''By enrolling in Starry Catch Learning, you acknowledge that you have read, understood, and agreed to be bound by these Terms and Conditions.''',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 26),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    BlocBuilder<SignupBloc, SignupState>(
                      builder: (context, state) {
                        final isTermsAccepted = state.isTermsAccepted;
                        return Checkbox(
                          value: isTermsAccepted,
                          onChanged: (value) {
                            if (value == null) return;
                            context.read<SignupBloc>().add(
                              SignupEvent.formFieldChanged(isTermsAccepted: value),
                            );
                          },
                        );
                      },
                    ),
                    Text(
                      '''I agree with the Terms & Conditions.''',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 60),

                 BtnPrimaryUtil(
                        onTap: () {
                          context.pop();
                        },
                        txtButton: "Continue",
                        borderRadius: 10,
                        colorBtn:  null,
                        sizeFont: 16,
                        fontWeight: FontWeight.w700,
                      ),
                      
                 

                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
