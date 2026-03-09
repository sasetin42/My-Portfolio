import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';

class HomeActionButtonsTeacher extends StatelessWidget {
  const HomeActionButtonsTeacher({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Dimension.of(context).paddingScreenHorizontal,
          ),
          child: Row(
            children: [
              Expanded(
                child: heroButtons(
                  onTap: () {
                    // context.push(StudentRoutes.addPointsStudent);
                  },
                  icon: Icons.account_balance_wallet_outlined,
                  label: "Points \nEarned",
                  colors: [AppColors.dirtyBlue, AppColors.dirtyBlue],
                ),
              ),
              const SizedBox(width: 10, height: 0.0),
              Expanded(
                child: heroButtons(
                  onTap: () {
                    // context.push(StudentRoutes.dashboad);
                  },
                  icon: Icons.dashboard_rounded,
                  label: 'Dashboard',
                  colors: [
                    const Color.fromARGB(255, 71, 69, 129),
                    const Color.fromARGB(255, 71, 69, 129),
                  ],
                ),
              ),
              const SizedBox(width: 10, height: 0.0),
              Expanded(
                child: heroButtons(
                  onTap: () {
                    // context.push(StudentRoutes.enrolledCourses);
                  },
                  icon: Icons.menu_book_rounded,
                  label: 'Manage \nSchedules',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 0.0, height: 16),
        SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: Dimension.of(context).paddingScreenHorizontal,
          ),
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [  
              buildCards(
                onTap: () {
                  // context.push(StudentRoutes.allCourses);
                },
                label: 'Discover\nStarry Students',
              ),
              const SizedBox(width: 14, height: 0.0),
              buildCards(
                onTap: () {
                  // bottomNavKey.currentState?.goToTab(1);
                },
                // color: Color(0xFFFC7642),
                label: 'Create\nStarry Courses',
                color: AppColors.dirtyBlue, 
              ),
            ],
          ),
        ),
      ],
    );
  }

  ConstrainedBox buildCards({
    String? label,
    Color? color,
    required VoidCallback onTap,
  }) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320),
      child: Container(
        decoration: BoxDecoration(
          color: color ?? AppColors.navyBlue,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 16.0,
                horizontal: 26,
              ),
              child: HeadingTextUtil(
                text: label ?? '',
                isOnInverseSurface: true,
                fontWeight: FontWeight.w700,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(26),
                  child: ComponentButtonScale(
                    onTap: onTap,
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          color: color ?? AppColors.navyBlue,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget heroButtons({
    List<Color>? colors,
    IconData? icon,
    String? label,
    required VoidCallback onTap,
  }) {
    return ComponentButtonScale(
      onTap: onTap,
      child: Container(
        height: 160,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            begin: const AlignmentGeometry.directional(0, 0),
            end: const AlignmentGeometry.directional(0, 1),
            colors: colors ?? [AppColors.navyBlue, AppColors.navyBlue],
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Icon(
                    icon ?? Icons.add_circle,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                TitleTextUtil(
                  text: label ?? 'Add points',
                  size: TitleSize.small,
                  fontWeight: FontWeight.w700,
                  isOnInverseSurface: true,
                  textAlignment: TextAlign.center,
                ),
              ],
            ),
            Positioned(
              bottom: 0,
              child: SvgPicture.asset(
                'assets/images/decoration/decoration-half-circle.svg',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
