import 'package:flutter/material.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/features/course/ui/calendar_schedule.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';

class CourseDetailsScreen extends StatelessWidget {
  const CourseDetailsScreen({super.key, required this.courseId});

  final String courseId;

  

  @override
  Widget build(BuildContext context) {
    // Set<DateTime> courseSchedule = {
    //   DateTime(2026, 1, 12),
    //   DateTime(2026, 1, 14),
    //   DateTime(2026, 1, 16),
    // };

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FD),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                automaticallyImplyLeading: true,
                title: const TitleTextUtil(
                  text: 'Course Details',
                  size: TitleSize.medium,
                  fontWeight: FontWeight.bold,
                ),
                centerTitle: true,
                backgroundColor: const Color(0xFFF6F6FD),
                actionsPadding: const EdgeInsets.symmetric(horizontal: 16),
                actions: [
                  ComponentButtonScale(
                    onTap: () {},
                    disableOpacity: true,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          width: 1,
                          color: Colors.grey.shade200,
                        ),
                      ),
                      padding: const EdgeInsets.all(6.0),
                      child: const Icon(
                        Icons.bookmark_border,
                        size: 20,
                        color: Color(0xFF3575B0),
                      ),
                    ),
                  ),
                ],
              ),
              SliverList(
                delegate: SliverChildListDelegate([
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimension.of(context).paddingScreenHorizontal,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(16),
                      child: SizedBox(
                        width: double.infinity,
                        height: 260,
                        child: Image.asset(
                          ImageCourseHeader.english,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Dimension.paddingHorizontal,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),

                        _courseProperties(),
                        const SizedBox(height: 16),

                        const HeadingTextUtil(
                          text: 'English Grammar',
                          size: HeadingSize.medium,
                          fontWeight: FontWeight.bold,
                          textColor: Color(0xFF000000),
                        ),

                        const SizedBox(height: 16),
                        const TitleTextUtil(
                          text: 'Description',
                          textColor: Color(0xFF3575B0),
                          fontWeight: FontWeight.bold,
                        ),
                        const SizedBox(height: 10),
                        BodyTextUtil(
                          text:
                              '''Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. ''',
                          size: BodySize.medium,
                          textColor: Colors.grey.shade700,
                        ),
                        const SizedBox(height: 16),
                        const TitleTextUtil(
                          text: 'Assigned Teacher',
                          textColor: Color(0xFF3575B0),
                          fontWeight: FontWeight.bold,
                        ),
                        const SizedBox(height: 10),
                        ComponentButtonScale(
                          onTap: () {},
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: const Color(0xFF858FD6).withAlpha(30),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            width: 2,
                                            color: Colors.white24,
                                          ),
                                        ),

                                        child: Padding(
                                          padding: const EdgeInsets.all(2.0),
                                          child: ClipOval(
                                            child: SizedBox(
                                              width: 36,
                                              height: 36,
                                              child: Image.asset(
                                                ImageTeacherAvatar.teacher1,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      const Expanded(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            TitleTextUtil(
                                              text: 'John Doe',
                                              fontWeight: FontWeight.bold,
                                            ),
                                            Icon(
                                              Icons.arrow_forward_rounded,
                                              color: Color(0xFF858FD6),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 32),
                        const TitleTextUtil(
                          text: 'Teacher Schedule',
                          textColor: Color(0xFF3575B0),
                          fontWeight: FontWeight.bold,
                        ),
                        const SizedBox(height: 10),
                        CalendarSchedule(courses: sampleCourseSchedules,),
                        const SizedBox(height: 200),
                      ],
                    ),
                  ),
                ]),
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 44,
                    offset: Offset(0, -5),
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(width: 1, color: const Color(0xFF3575B0)),
                      ),
                      child: const LabelTextUtil(
                        text: '300 pts',
                        textColor: Color(0xFF3575B0),
                        fontWeight: FontWeight.w700,
                        customFontSize: 18,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ComponentButtonScale(
                        onTap: () {},
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF3575B0),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: const Center(
                            child: LabelTextUtil(
                              text: 'Enroll Now',
                              customFontSize: 18,
                              textColor: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Row _courseProperties() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: const Color(0xFF3575B0).withAlpha(20),
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(
                  Icons.access_time_rounded,
                  size: 20,
                  color: Color(0xFF3575B0),
                ),
              ),
            ),
            const SizedBox(height: 6),
            const LabelTextUtil(text: '2 Hours', size: LabelSize.medium),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: const Color(0xFF3575B0).withAlpha(20),
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(
                  Icons.person_add_alt,
                  size: 20,

                  color: Color(0xFF3575B0),
                ),
              ),
            ),
            const SizedBox(height: 6),
            const LabelTextUtil(text: '10 Student', size: LabelSize.medium),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: const Color(0xFF3575B0).withAlpha(20),
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(
                  Icons.star_border,
                  size: 20,

                  color: Color(0xFF3575B0),
                ),
              ),
            ),
            const SizedBox(height: 6),
            const LabelTextUtil(text: '4.8', size: LabelSize.medium),
          ],
        ),
      ],
    );
  }
}
