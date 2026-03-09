import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/components/avatar.dart';
import 'package:starry_app/core/components/dialogs/payment_method_dialog.dart';
import 'package:starry_app/core/components/dialogs/payment_transaction_details.dart';
import 'package:starry_app/core/components/shimmer_box.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/components/buttons/component_button.dart';
import 'package:starry_app/core/utils/text.dart';
import 'package:starry_app/features/account/ui/bloc/user_bloc.dart';

class AccountScreenStudent extends StatelessWidget {
  const AccountScreenStudent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FD),
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            // pinned: true,
            toolbarHeight: 0,
            systemOverlayStyle: SystemUiOverlayStyle(
              statusBarColor: Colors.white,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            ),
          ),
          SliverToBoxAdapter(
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
                  top: 0,
                  right: 0,
                  child: Image.asset(
                    AssetsDecoration.bgAccount,
                    fit: BoxFit.cover,
                  ),
                ),

                Column(
                  children: [
                    const SizedBox(width: 0.0, height: 30),
                    headerContent(context),
                    const SizedBox(width: 0.0, height: 30),
                  ],
                ),
              ],
            ),
          ),
          SliverFillRemaining(
            // fillOverscroll: false,
            hasScrollBody: false,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),

              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 50,
                    offset: Offset(0, -1),
                  ),
                ],
              ),
              child: BlocBuilder<UserBloc, UserState>(
                builder: (context, state) {
                  return switch (state) {
                    UserStateLoading(:final cachedUser)
                        when cachedUser != null =>
                      userDetailColumn(user: cachedUser),

                    UserStateSuccess(:final user) => userDetailColumn(
                      user: user,
                    ),
                    UserStateError(:final cachedUser) when cachedUser != null =>
                      userDetailColumn(user: cachedUser),
                    _ => userDetailLoading(),
                  };
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Column userDetailLoading() {
    return Column(
      children: [
        detail(title: 'Full Name', isLoading: true),
        detail(title: 'Birthdate', isLoading: true),
        detail(title: 'Country', isLoading: true),
        detail(title: 'Gender', isLoading: true),
      ],
    );
  }

  Column userDetailColumn({required User user}) {
    return Column(
      children: [
        detail(title: 'Full Name', value: user.fullName),
        detail(title: 'Birthdate', value: user.birthDateFormatted),
        detail(title: 'Country', value: user.countryText),
        detail(title: 'Gender', value: user.genderText),
      ],
    );
  }

  Widget headerContent(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 32),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                const BoxShadow(
                  color: Colors.black26,
                  blurRadius: 50,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocBuilder<UserBloc, UserState>(
                  builder: (context, state) {
                    return switch (state) {
                      UserStateLoading(:final cachedUser)
                          when cachedUser != null =>
                        userCardDetail(user: cachedUser),
                      UserStateSuccess(:final user) => userCardDetail(
                        user: user,
                      ),
                      UserStateError(:final cachedUser)
                          when cachedUser != null =>
                        userCardDetail(user: cachedUser),
                      _ => userCardLoading(),
                    };
                  },
                ),

                const SizedBox(width: 0.0, height: 22),
                Row(
                  children: [
                    Expanded(
                      child: ComponentButton(
                        paddingHorizontal: 16,
                        paddingVertical: 16,
                        onTap: () {
                          showPaymentMethodDialog(
                            context: context,
                            onContinue: () {
                              context.pop();

                              showPaymentTransactionDetailsDialog(
                                context: context,
                                onContinue: () {},
                              );
                            },
                          );
                        },

                        color: AppColors.dirtyBlue,
                        isInkWell: true,
                        label: 'Add points',
                      ),
                    ),
                    const SizedBox(width: 16),
                    IconButton(
                      onPressed: () {
                        context.push(StudentRoutes.studentSettings);
                      },
                      style: ButtonStyle(
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              16,
                            ), // adjust corner radius
                          ),
                        ),
                        padding: const WidgetStatePropertyAll(
                          EdgeInsets.symmetric(vertical: 14, horizontal: 14),
                        ),
                        backgroundColor: WidgetStatePropertyAll(
                          Colors.grey.shade200,
                        ),
                      ),
                      icon: const Icon(
                        Icons.settings,
                        color: AppColors.dirtyBlue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Align(
            alignment: Alignment.topCenter,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.navyBlue,
                borderRadius: BorderRadius.circular(40),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.military_tech_outlined, color: Colors.white),
                  SizedBox(width: 12),
                  LabelTextUtil(
                    text: "Advance",
                    isOnInverseSurface: true,
                    // customFontSize: 18,
                  ),
                  SizedBox(width: 12),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Row userCardLoading() {
    return const Row(
      children: [
        ShimmerBox(widht: 100, height: 100, borderRadius: 100),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShimmerBox(widht: double.infinity, height: 10),
              SizedBox(height: 4),
              ShimmerBox(widht: 80, height: 16),
              SizedBox(height: 10),
              Row(
                children: [
                  ShimmerBox(widht: 30, height: 10),
                  SizedBox(width: 6),
                  ShimmerBox(widht: 30, height: 10),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Row userCardDetail({required User user}) {
    return Row(
      children: [
        SizedBox(
          width: 100,
          height: 100,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: AvatarComponent(
              radius: 50,
              borderColor: Colors.grey.shade200,
            ),
          ),
        ),
        const SizedBox(width: 16, height: 0),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              HeadingTextUtil(
                text: user.fullName,
                fontWeight: FontWeight.bold,
                softWrap: false,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textColor: AppColors.navyBlue,
              ),
              const SizedBox(width: 0.0, height: 4),
              BodyTextUtil(
                text: user.email,
                size: BodySize.medium,
                textColor: Colors.grey.shade500,
              ),
              const SizedBox(width: 0.0, height: 10),
              const Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  HeadingTextUtil(
                    text: '26,165',
                    textColor: AppColors.dirtyBlue,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: 6),
                  LabelTextUtil(
                    text: 'pts',
                    fontWeight: FontWeight.bold,
                    textColor: AppColors.dirtyBlue,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Container detail({
    required String title,
    String? value,
    bool isLoading = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade100, width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          LabelTextUtil(text: title),
          isLoading
              ? const ShimmerBox(widht: 60, height: 12)
              : BodyTextUtil(
                  text: value ?? '',
                  fontWeight: FontWeight.w400,
                  textColor: Colors.grey,
                  size: BodySize.medium,
                ),
        ],
      ),
    );
  }
}
