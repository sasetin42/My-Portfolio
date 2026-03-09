import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/components/logo_image_container.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: Colors.white,
        // leading: Padding(
        //   padding: const EdgeInsets.only(left: 8.0, top: 8),
        //   child: BtnBackUtil(
        //     iconColor: const Color(0xFF051339),
        //     onTap: () {
        //       context.go(AuthenticationRoutes.);
        //     },
        //   ),
        // ),
      ),

      body: SafeArea(
        child: Column(
          // mainAxisSize: MainAxisSize.,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const LogoImageContainer(),
            const SizedBox(height: 32),
            const Text(
              "Learning starts with you:\n Are you a Student or a Teacher?",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 40),
            Column(
              children: [
                ButtonRoleSelection(
                  label: "I'm a Student",
                  onTap: () {
                    context.push(AuthenticationRoutes.login);
                  },
                ),
                const SizedBox(width: 24),
                ButtonRoleSelection(
                  onTap: () {
                    context.push(AuthenticationRoutes.login);
                  },
                  label: "I'm a Teacher",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ButtonRoleSelection extends StatelessWidget {
  const ButtonRoleSelection({
    super.key,
    this.icon,
    required this.onTap,
    this.label,
    this.btncolor,
    this.iconBg,
  });

  final String? label;
  final Color? btncolor;
  final Color? iconBg;
  final IconData? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 14),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 32.0),
            child: Material(
              color: btncolor ?? const Color(0xFF051339),
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: onTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // SizedBox(width: 50),
                      Text(
                        label ?? 'Student',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: iconBg ?? const Color.fromARGB(255, 255, 255, 255),
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: iconBg ?? const Color(0xFFFFFFFF),
                  shape: BoxShape.circle,
                  border: BoxBorder.all(color: Colors.black, width: 4),
                ),

                child: Icon(
                  icon ?? Icons.person,
                  color: const Color(0xFF051339),
                  size: 32,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
