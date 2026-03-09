import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/core/components/buttons/button_icon.dart';
import 'package:starry_app/core/components/component_avatar_user.dart';
import 'package:starry_app/core/components/containers/component_container_rounded.dart';
import 'package:starry_app/core/utils/text.dart';

class AccountScreenTeacher extends StatelessWidget {
  const AccountScreenTeacher({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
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
            child: Image.asset(AssetsDecoration.bgAccount, fit: BoxFit.cover),
          ),
          CustomScrollView(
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(width: 0.0, height: 30),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: Colors.black12, blurRadius: 10),
                        ],
                      ),
                      child: const ComponentAvatarUser(size: 120),
                    ),
                    const SizedBox(width: 0.0, height: 30),
                    const HeadingTextUtil(text: "Teacher's Name"),
                    const SizedBox(width: 0.0, height: 10),
                    const ComponentContainerRounded(
                      borderRasius: 40,
                      paddingV: 6,
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromARGB(10, 0, 0, 0),
                          blurRadius: 8,
                        ),
                      ],
                      child: LabelTextUtil(
                        text: "teacher@example.com",
                        textColor: Color.fromARGB(255, 118, 86, 173),
                      ),
                    ),
                    const SizedBox(width: 0.0, height: 40),
                  ],
                ),
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    boxShadow: [
                      BoxShadow(color: Color.fromARGB(6, 0, 0, 0), blurRadius: 10),
                    ],
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 16,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: ComponentContainerRounded(
                                paddingV: 10,
                                color: const Color.fromARGB(255, 33, 107, 243),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        LabelTextUtil(text: "Earn Points", isOnInverseSurface: true,),
                                        HeadingTextUtil(text: "100.00", isOnInverseSurface: true,),
                                      ],
                                    ),
                                    ComponentButtonIcon(
                                      onTap: () {},
                                      // colorBtn: Colors.blue,             
                                                                                              
                                      iconColor: const Color.fromARGB(255, 33, 107, 243),  
                                      iconData:
                                          Icons.account_balance_wallet_outlined,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      button(onTap: () {}, label: "Edit personal details"),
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
                        onTap: () {},
                        label: "Logout",
                        icon: Icons.logout_rounded,
                        iconColor: Colors.redAccent,
                      ),
                      const SizedBox(width: 0.0, height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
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
