import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starry_app/app/app_state/bloc/bloc/authentication_bloc.dart';
import 'package:starry_app/dependencies/dependencies_dev.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/components/dialogs/logout_dialog.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/features/account/ui/bloc/user_bloc.dart';
import 'package:starry_app/core/components/component_avatar_user.dart';
import 'package:starry_app/core/utils/text.dart';

class MainDrawerStudent extends StatelessWidget {
  const MainDrawerStudent({super.key, required this.currentRoute});

  final String currentRoute;

  void navigateAfterClose(BuildContext context, String route) async {
    Scaffold.of(context).closeDrawer();
    // await Future.delayed(const Duration(milliseconds: 200));
    context.go(route);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.navyBlue,
      child: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 16.0),
                  child: HeadingTextUtil(
                    text: 'Starry Catch',
                    fontWeight: FontWeight.bold,
                    textColor: Colors.white,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: 20,
                    right: 10,
                    top: 10,
                  ),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      icon: const Icon(
                        Icons.close_rounded,
                        color: Colors.white30,
                        size: 20,
                      ),
                      onPressed: () {
                        Scaffold.of(context).closeDrawer();
                      },
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                children: [
                  _buildTile(
                    onTap: () =>
                        navigateAfterClose(context, StudentRoutes.home),
                    title: "Home",
                    routeName: StudentRoutes.home,
                    currentRoute: currentRoute,
                    icon: Icons.home_outlined,
                  ),
                  _buildTile(
                    onTap: () => navigateAfterClose(
                      context,
                      StudentRoutes.transactionHistory,
                    ),
                    title: "Transaction History",
                    routeName: StudentRoutes.transactionHistory,
                    currentRoute: currentRoute,
                    icon: Icons.history_rounded,
                  ),
                  _buildTile(
                    onTap: () =>
                        navigateAfterClose(context, StudentRoutes.message),
                    title: "Message",
                    routeName: StudentRoutes.message,
                    currentRoute: currentRoute,
                    icon: Icons.message,
                  ),
                  _buildTile(
                    onTap: () =>
                        navigateAfterClose(context, StudentRoutes.savedFiles),
                    title: "Saved Files",
                    routeName: StudentRoutes.savedFiles,
                    currentRoute: currentRoute,
                    icon: Icons.save_outlined,
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.0),
              child: Divider(color: Colors.white12),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                children: [
                  _buildTile(
                    onTap: () {
                      navigateAfterClose(context, StudentRoutes.helpAndSupport);
                    },
                    title: "FAQs",
                    routeName: StudentRoutes.helpAndSupport,
                    currentRoute: currentRoute,
                    icon: Icons.message_outlined,
                  ),
                  _buildTile(
                    onTap: () {
                      debugPrint('You want to log out');
                      showLogoutDialog(
                        context: context,
                        onLogout: () {
                          getit<AuthenticationBloc>().add(
                            const AuthenticationEvent.userLoggedOut(),
                          );
                        },
                      );
                    },
                    title: "Logout",
                    routeName: '',
                    currentRoute: currentRoute,
                    icon: Icons.logout_rounded,
                  ),

                  const SizedBox(height: 16),
                  BlocBuilder<UserBloc, UserState>(
                    builder: (context, state) {
                      return switch (state) {
                        UserStateLoading(:final cachedUser)
                            when cachedUser != null =>
                          profileSection(
                            avatar: ComponentAvatarUser(
                              type: AvatarType.cached,
                              bytes: cachedUser.avatarBytes,
                            ),
                            email: cachedUser.emailText,
                            name: cachedUser.fullName,
                          ),
                        UserStateSuccess(:final user) => profileSection(
                          avatar: ComponentAvatarUser(
                            type: AvatarType.cached,
                            bytes: user.avatarBytes,
                          ),
                          email: user.emailText,
                          name: user.fullName,
                        ),
                        UserStateError(:final cachedUser)
                            when cachedUser != null =>
                          profileSection(
                            avatar: ComponentAvatarUser(
                              type: AvatarType.cached,
                              bytes: cachedUser.avatarBytes,
                            ),
                            email: cachedUser.emailText,
                            name: cachedUser.fullName,
                          ),
                        _ => const Center(child: CircularProgressIndicator()),
                      };
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row profileSection({String? name, String? email, Widget? avatar}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 12.0, bottom: 2),
              child: Container(
                decoration: BoxDecoration(
                  border: BoxBorder.all(
                    color: const Color(0xFF4F4E86),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child:
                      avatar ??
                      const ComponentAvatarUser(type: AvatarType.defaultAvatar),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Skeletonizer(
                enabled: false,
                child: TitleTextUtil(
                  text: name ?? 'Student Name',
                  // customFontSize: 20,
                  maxLines: 1,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  textColor: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Skeletonizer(
                enabled: false,
                child: LabelTextUtil(
                  text: email ?? 'example@gmail.com',
                  fontWeight: FontWeight.w600,
                  textColor: const Color(0xFF4F4E86),
                  maxLines: 1,

                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  ListTile _buildTile({
    required String title,
    required String routeName,
    required String currentRoute,
    Widget? customIcon,
    IconData? icon,
    Color? iconColor,
    required VoidCallback onTap,
    double? iconSize,
    double? fontSize,
    FontWeight? fontWeight,
    double? paddingLeft,
    double? paddingTop,
    double? paddingRight,
    double? paddingBottom,
  }) {
    final bool isSelected = currentRoute == routeName;
    return ListTile(
      dense: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
      leading:
          customIcon ??
          Icon(
            icon ?? Icons.logout_rounded,
            color: isSelected ? (iconColor ?? Colors.white) : Colors.white54,
            size: iconSize ?? 22,
          ),
      selected: isSelected,
      selectedTileColor: const Color(0xFF1B1939),
      // selectedTileColor: const Color(0xFFDEEAF5),
      contentPadding: EdgeInsets.only(
        left: paddingLeft ?? 32,
        top: paddingTop ?? 0,
        bottom: paddingBottom ?? 0,
        right: paddingRight ?? 0,
      ),
      title: LabelTextUtil(
        text: title,
        customFontSize: fontSize ?? 16,
        textColor: isSelected ? (Colors.white) : Colors.white54,
        fontWeight: isSelected
            ? (fontWeight ?? FontWeight.w700)
            : FontWeight.w400,
      ),
      onTap: onTap,
    );
  }
}
