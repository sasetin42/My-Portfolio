import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starry_app/app/app_state/bloc/bloc/authentication_bloc.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/core/components/shimmer_box.dart';
import 'package:starry_app/dependencies/dependencies_dev.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/components/dialogs/logout_dialog.dart';
import 'package:starry_app/features/account/ui/bloc/user_bloc.dart';
import 'package:starry_app/core/components/component_avatar_user.dart';
import 'package:starry_app/core/utils/text.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FD),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Stack(
                children: [
                  Positioned(
                    right: -200,
                    top: -150,

                    child: Image.asset(
                      AssetsDecoration.blurOrnament,
                      width: 600,
                      height: 600,
                      fit: BoxFit.contain,
                    ),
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
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: BlocBuilder<UserBloc, UserState>(
                              builder: (context, state) {
                                return switch (state) {
                                  UserStateLoading(:final cachedUser)
                                      when cachedUser != null =>
                                    ComponentAvatarUser(
                                      size: 120,
                                      type: AvatarType.cached,

                                      bytes: cachedUser.avatarBytes,
                                    ),
                                  UserStateSuccess(:final user) =>
                                    ComponentAvatarUser(
                                      size: 120,
                                      type: AvatarType.cached,

                                      bytes: user.avatarBytes,
                                    ),
                                  UserStateError(:final cachedUser)
                                      when cachedUser != null =>
                                    ComponentAvatarUser(
                                      size: 120,
                                      type: AvatarType.cached,

                                      bytes: cachedUser.avatarBytes,
                                    ),
                                  _ => const ShimmerBox(),
                                };
                              },
                            ),
                          ),
                          Positioned(
                            bottom: -14,
                            right: 0,
                            left: 0,
                            child: Center(
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: BoxBorder.all(
                                    width: 4,
                                    color: Colors.white,
                                  ),
                                ),
                                child: CircleAvatar(
                                  backgroundColor: const Color(0xFF858FD6),
                                  child: IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.edit_outlined),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 0.0, height: 16),
                      BlocBuilder<UserBloc, UserState>(
                        builder: (context, state) {
                          return switch (state) {
                            UserStateLoading(:final cachedUser)
                                when cachedUser != null =>
                              fullName(user: cachedUser),
                            UserStateSuccess(:final user) => fullName(user: user),
                            UserStateError(:final cachedUser)
                                when cachedUser != null =>
                              fullName(user: cachedUser),

                            _ => const Skeletonizer(
                              enabled: false,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  HeadingTextUtil(
                                    text: '-',
                                    fontWeight: FontWeight.bold,
                                  ),
                                ],
                              ),
                            ),
                          };
                        },
                      ),
                      const SizedBox(width: 0.0, height: 8),
                      BlocBuilder<UserBloc, UserState>(
                        builder: (context, state) {
                          return switch (state) {
                            UserStateLoading(:final cachedUser)
                                when cachedUser != null =>
                              emailData(user: cachedUser),
                            UserStateSuccess(:final user) => emailData(user: user),
                            UserStateError(:final cachedUser)
                                when cachedUser != null =>
                              emailData(user: cachedUser),

                            _ => const Skeletonizer(
                              enabled: false,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  HeadingTextUtil(
                                    text: '-',
                                    fontWeight: FontWeight.bold,
                                  ),
                                ],
                              ),
                            ),
                          };
                        },
                      ),

                      const SizedBox(width: 0.0, height: 40),
                      Container(
                        height: 40,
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

                  SafeArea(
                    child: AppBar(
                      automaticallyImplyLeading: true,
                      backgroundColor: Colors.transparent,
                    ),
                  ),
                ],
              ),
            ),
            SliverFillRemaining(
              // fillOverscroll: false,
              hasScrollBody: false,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: const BoxDecoration(color: Colors.white),
                child: Column(
                  children: [
                    button(
                      onTap: () {
                        context.push(StudentRoutes.editPersonalDetails);
                      },
                      label: "Edit personal details",
                    ),
                    button(
                      onTap: () {},
                      label: "Change Email Address",
                      icon: Icons.email_outlined,
                    ),
                    button(
                      onTap: () {},
                      label: "Change password",
                      icon: Icons.lock_outline,
                    ),
                    button(
                      onTap: () {},
                      label: "Linked Accounts",
                      icon: Icons.manage_accounts_rounded,
                    ),
                    button(
                      onTap: () {
                        showLogoutDialog(
                          context: context,
                          onLogout: () {
                            getit<AuthenticationBloc>().add(
                              const AuthenticationEvent.userLoggedOut(),
                            );
                          },
                        );
                      },
                      label: "Logout",
                      icon: Icons.logout_rounded,
                      iconColor: Colors.redAccent,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Container emailData({required User user}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(60),
      ),
      child: BodyTextUtil(
        text: user.email,
        size: BodySize.medium,
        textColor: const Color(0xFF858FD6),
      ),
    );
  }

  Skeletonizer fullName({required User user}) {
    return Skeletonizer(
      enabled: false,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          HeadingTextUtil(text: user.fullName, fontWeight: FontWeight.bold),
        ],
      ),
    );
  }

  Widget button({
    required VoidCallback onTap,
    IconData? icon,
    String? label,
    Color? iconColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Material(
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color.fromARGB(153, 232, 232, 232),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      icon ?? Icons.edit_outlined,
                      color: iconColor ?? Colors.black26,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                LabelTextUtil(text: label ?? 'Label Button'),
                const Spacer(),
                const Icon(Icons.arrow_forward_ios_rounded, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
