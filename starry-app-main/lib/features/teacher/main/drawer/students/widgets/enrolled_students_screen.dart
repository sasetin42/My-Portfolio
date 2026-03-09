import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/routing/teacher_routes.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/components/appbar/app_bar_util.dart';
import 'package:starry_app/core/components/card_util.dart';
import 'package:starry_app/core/utils/text.dart';

class EnrolledStudentsScreen extends StatelessWidget {
  const EnrolledStudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // drawer: MainDrawerTeacher(currentRoute: TeacherRoutes.students),
      appBar: AppBarUtil(
        // heightAppBar: 60,
        title: const TitleTextUtil(text: 'Students', fontWeight: FontWeight.w700),
        titleSpacing: 0,

        leading: Builder(
          builder: (context) {
            return IconButton(
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              icon: const Icon(Icons.menu_rounded),
            );
          },
        ),
        actionPaddingH: 16,
        actions: [
          InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(40),
            child: const CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.lightBlueContainer,
              child: Text(
                "S",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: CardUtil(
                    isButton: true,
                    onTap: () {
                      context.go(TeacherRoutes.studentProfile);
                    },
                    paddingVertical: 10,
                    color: const Color.fromARGB(255, 223, 241, 255),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TitleTextUtil(
                              text: 'Janray Causaren',
                              fontWeight: FontWeight.w700,
                            ),
                            SizedBox(height: 4),
                            TitleTextUtil(
                              text: 'janray.causaren@fusionbuild.tech',
                              size: TitleSize.small,
                            ),
                          ],
                        ),
                        Icon(Icons.arrow_forward_ios_rounded, size: 18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Row(
            //   children: [
            //     Column(
            //       mainAxisSize: MainAxisSize.min,
            //       children: [
            //         Expanded(
            //           child: Container(
            //             width: 6,
                        
            //             decoration: BoxDecoration(color: Colors.green),
            //           ),
            //         ),
            //       ],
            //     ),
            //     Material(
            //       color: Color(0xFF4D85BA),
            //       elevation: 0,
            //       borderRadius: BorderRadius.circular(10),
            //       child: InkWell(
            //         borderRadius: BorderRadius.circular(10),
            //         onTap: () {},
            //         child: Padding(
            //           padding: EdgeInsets.symmetric(
            //             vertical: 26.0,
            //             horizontal: 24,
            //           ),
            //           child: TitleTextUtil(
            //             text: 'janray.causaren@fusionbuild.tech',
            //             size: TitleSize.small,
            //           ),
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
            SwipeActionCard(email: 'email', onAccept: (){}, onDeny: (){})
          ],
        ),
      ),
    );
  }
}

class SwipeActionCard extends StatelessWidget {
  final String email;
  final VoidCallback onAccept;
  final VoidCallback onDeny;

  const SwipeActionCard({
    super.key,
    required this.email,
    required this.onAccept,
    required this.onDeny,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(email),
      direction: DismissDirection.horizontal,
      background: Container(
        color: Colors.green,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 24),
        child: const Icon(Icons.check, color: Colors.white, size: 28),
      ),
      secondaryBackground: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Icon(Icons.close, color: Colors.white, size: 28),
      ),
      onDismissed: (direction) {
        if (direction == DismissDirection.startToEnd) {
          onAccept();
        } else if (direction == DismissDirection.endToStart) {
          onDeny();
        }
      },
      child: Material(
        color: const Color(0xFF4D85BA),
        borderRadius: BorderRadius.circular(10),
        elevation: 0,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {}, // optional click
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 26.0,
              horizontal: 24.0,
            ),
            child: Row(
              children: [
                Expanded(
                  child: TitleTextUtil(
                    text: email,
                    size: TitleSize.small,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}