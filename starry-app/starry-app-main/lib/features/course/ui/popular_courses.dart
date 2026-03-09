import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/app_state/domain/entities/course/course.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/components/component_course_level.dart';
import 'package:starry_app/core/components/avatar.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';
import 'package:starry_app/core/components/component_section_title.dart';
import 'package:starry_app/features/course/ui/bloc/course_bloc.dart';

class PopularCourses extends StatelessWidget {
  const PopularCourses({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ComponentSectionTitle(
          context: context,
          title: 'Popular Courses',
          onTap: () {},
          labelExpandContent: 'View All',
        ),
        const SizedBox(height: 8),
        BlocBuilder<CourseBloc, CourseState>(
          builder: (context, state) {
            final List<Course> allCourses = state.allCourses;

            return SizedBox(
              height: 500,
              child: ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(
                  horizontal: Dimension.of(context).paddingScreenHorizontal,
                ),
                itemCount: allCourses.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final course = allCourses[index];

                  return CardPopularCourses(
                    courseId: course.courseId,
                    courseTitle: course.title,
                    headerUrl: course.headerUrl,
                    teacherId: course.teacher.id,
                    teacherName: course.teacher.fullName,
                    courseLevel: course.level,
                    imgHeaderAssetString: course.headerUrl,
                    avatarImgAssetString: course.teacher.avatarUrl,
                    price: course.price,
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}

class CardPopularCourses extends StatelessWidget {
  final int courseId;
  final String courseTitle;
  final String imgHeaderAssetString;
  final String avatarImgAssetString;
  final String? description;
  final String headerUrl;
  final int teacherId;
  final String teacherName;
  final double price;
  final CourseLevel courseLevel;

  const CardPopularCourses({
    super.key,
    required this.courseId,
    required this.courseTitle,
    required this.headerUrl,
    required this.teacherId,
    required this.teacherName,
    required this.price,
    this.description,
    required this.courseLevel,
    required this.imgHeaderAssetString,
    required this.avatarImgAssetString,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320),
      child: ComponentButtonScale(
        behavior: HitTestBehavior.deferToChild,
        onTap: () {
          debugPrint('card tapped');
          context.push(StudentRoutes.courseRoutesHelper('4'));
        },
        child: Container(
          margin: const EdgeInsets.only(right: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
            boxShadow: [
              const BoxShadow(
                color: Color.fromARGB(9, 0, 0, 0),
                blurRadius: 4,
                offset: Offset(0, 4),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(16),
                  child: SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: Image.asset(imgHeaderAssetString, fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(width: 0.0, height: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // LabelTextUtil(
                    //       text: 'Course Title',
                    //       fontWeight: FontWeight.w700,
                    //       size: LabelSize.medium,
                    //       isOnInverseSurface: true,
                    //       textColor: Colors.black12,
                    //     ),
                    TitleTextUtil(
                      text: courseTitle,
                      fontWeight: FontWeight.w700,
                    ),
                  ],
                ),
                const SizedBox(width: 0.0, height: 4),
                Row(
                  children: <Widget>[
                    const LabelTextUtil(text: "5.5", textColor: Colors.black54),
                    const Icon(
                      Icons.star_rate_rounded,
                      color: Colors.amber,
                      size: 18,
                    ),
                    const SizedBox(width: 2, height: 0.0),
                    LabelTextUtil(
                      text: "(12 Reviews)",
                      size: LabelSize.medium,
                      textColor: Colors.grey.shade400,
                    ),
                  ],
                ),
                const SizedBox(width: 0.0, height: 10),
                ComponentCourseLevel(courseLevel: courseLevel),
                const SizedBox(width: 0.0, height: 10),
                Row(
                  children: [
                    AvatarComponent(assetPath: avatarImgAssetString),
                    const SizedBox(width: 6, height: 0.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const LabelTextUtil(
                          text: 'by Teacher',
                          fontWeight: FontWeight.w600,
                          size: LabelSize.medium,
                          isOnInverseSurface: true,
                          textColor: Colors.black12,
                        ),
                        TitleTextUtil(
                          text: teacherName,
                          size: TitleSize.small,
                          fontWeight: FontWeight.w700,
                          textColor: Colors.black87,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(width: 0.0, height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const LabelTextUtil(
                            text: 'Points',
                            textColor: Colors.black26,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              LabelTextUtil(
                                text: '$price',
                                textColor: AppColors.navyBlue,
                                customFontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10, height: 0.0),

                    Expanded(
                      child: ComponentButtonScale(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          debugPrint('button tapped');
                        },

                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: AppColors.navyBlue,
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  const Icon(
                                    Icons.play_arrow_rounded,
                                    color: Colors.transparent,
                                  ),
                                  LabelTextUtil(
                                    textColor: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    text: 'Start the Course'.toUpperCase(),
                                  ),
                                  const Icon(
                                    Icons.arrow_forward_rounded,
                                    color: Color.fromARGB(
                                      255,
                                      207,
                                      207,
                                      207,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 0.0, height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
