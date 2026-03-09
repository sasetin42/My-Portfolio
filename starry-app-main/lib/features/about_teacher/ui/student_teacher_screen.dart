import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/components/card_util.dart';
import 'package:starry_app/core/utils/text.dart';

class StudentTeacherScreen extends StatelessWidget {
  const StudentTeacherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 32),
                _buildTeacherBtn(context),
                const SizedBox(height: 16),
                _buildTeacherBtn(context),
                const SizedBox(height: 16),
                _buildTeacherBtn(context),
                const SizedBox(height: 16),
                _buildTeacherBtn(context),
                const SizedBox(height: 16),
                
              ],
            ),
          ),
        ),
      ),
    );
  }

  Row _buildTeacherBtn(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CardUtil(
            isButton: true,
            color: const Color.fromARGB(255, 230, 243, 255),
            paddingVertical: 16,
            onTap: () {
              // context.push(StudentRoutes.meetConference);
              context.push(StudentRoutes.teacherDetails);
            },
            child: Row(
              children: [
                const CircleAvatar(radius: 32, child: Text('J')),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TitleTextUtil(text: 'Johnnnn Doeeee'),
                    const TitleTextUtil(
                      text: 'teacher\'s descriptionsssss',
                      size: TitleSize.small,
                    ),

                    Row(
                      children: [
                        ...List.generate(
                          4,
                          (index) => const Icon(
                            Icons.star_rounded,
                            color: Colors.amber,
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const LabelTextUtil(text: '5.5'),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 150, 208, 255),
                            borderRadius: BorderRadius.circular(6),
                          ),

                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                              // vertical: 4.0,
                              horizontal: 6,
                            ),
                            child: TitleTextUtil(
                              text: '3',
                              size: TitleSize.small,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const TitleTextUtil(
                          text: 'Active Courses',
                          size: TitleSize.small,
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.arrow_forward_ios_rounded, size: 16,),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
