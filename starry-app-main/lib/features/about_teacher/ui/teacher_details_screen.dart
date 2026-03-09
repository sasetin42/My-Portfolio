import 'package:flutter/material.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/core/components/padding.dart';
import 'package:starry_app/features/course/ui/calendar_schedule.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';

class TeacherDetailsScreen extends StatelessWidget {
  const TeacherDetailsScreen({super.key, required this.teacherId});

  final String teacherId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FD),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: true,
            title: const TitleTextUtil(
              text: "Teacher's Profile",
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
                    border: Border.all(width: 1, color: Colors.grey.shade200),
                  ),
                  padding: const EdgeInsets.all(6.0),
                  child: const Icon(
                    Icons.favorite_border_rounded,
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
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(16),
                        child: SizedBox(
                          width: double.infinity,
                          height: 260,
                          child: Image.asset(
                            ImageTeacherAvatar.teacher1,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              HeadingTextUtil(
                                text: 'Joshephine Bracken',
                                size: HeadingSize.small,
                                fontWeight: FontWeight.bold,
                                textColor: Color(0xFF000000),
                              ),
                              LabelTextUtil(
                                text: 'Programming Teacher',
                                fontWeight: FontWeight.w700,
                                size: LabelSize.medium,
                                isOnInverseSurface: true,
                                textColor: Colors.black,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {},
                                style: ButtonStyle(
                                  shape: WidgetStatePropertyAll(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        8,
                                      ), // adjust corner radius
                                    ),
                                  ),
                                  backgroundColor: WidgetStatePropertyAll(
                                    Colors.grey.shade100,
                                  ),
                                ),
                                icon: Icon(
                                  Icons.call,
                                  color: Colors.blue.shade400,
                                ),
                              ),
                              const SizedBox(width: 6),
                              IconButton(
                                onPressed: () {},
                                style: ButtonStyle(
                                  shape: WidgetStatePropertyAll(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        8,
                                      ), // adjust corner radius
                                    ),
                                  ),
                                  backgroundColor: WidgetStatePropertyAll(
                                    Colors.grey.shade100,
                                  ),
                                ),
                                icon: Icon(
                                  Icons.message_rounded,
                                  color: Colors.blue.shade400,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            const BoxShadow(
                              color: Colors.black12,
                              offset: Offset(0, 1),
                              blurRadius: 26,
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                LabelTextUtil(
                                  text: 'Experience',
                                  size: LabelSize.medium,
                                  textColor: Colors.grey.shade500,
                                ),
                                const LabelTextUtil(
                                  text: '8+ years',
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                LabelTextUtil(
                                  text: 'Rating',
                                  size: LabelSize.medium,
                                  textColor: Colors.grey.shade500,
                                ),
                                const LabelTextUtil(
                                  text: '4.5',
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                LabelTextUtil(
                                  text: 'Students',
                                  size: LabelSize.medium,
                                  textColor: Colors.grey.shade500,
                                ),
                                const LabelTextUtil(
                                  text: '12',
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              const PaddingComponent(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TitleTextUtil(
                      text: "Biography",
                      size: TitleSize.medium,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: 16),
                  ],
                ),
              ),
              PaddingComponent(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TitleTextUtil(
                      text: "Education",
                      size: TitleSize.medium,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          const Row(
                            children: [
                              LabelTextUtil(
                                text: 'University of the Philippines',
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                          const BodyTextUtil(
                            text: '2022 - 2025',
                            size: BodySize.medium,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 1,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade100,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Row(
                            children: [
                              LabelTextUtil(
                                text: 'Ateneo ',
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                          const BodyTextUtil(
                            text: '2022 - 2025',
                            size: BodySize.medium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              PaddingComponent(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TitleTextUtil(
                      text: "Schedule of Classes",
                      size: TitleSize.medium,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 16),
                    buildCardScheduleClasses(),
                    const SizedBox(height: 16),
                    buildCardScheduleClasses(),
                    const SizedBox(height: 16),
                    buildCardScheduleClasses(),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              const PaddingComponent(
                child: TitleTextUtil(
                  text: "Teacher Schedule",
                  size: TitleSize.medium,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 32),
              PaddingComponent(
                child: CalendarSchedule(courses: sampleCourseSchedules),
              ),
              const SizedBox(height: 32),
              PaddingComponent(
                child: ComponentButtonScale(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                            horizontal: 26,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.blue,
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TitleTextUtil(text: 'View my courses', isOnInverseSurface: true,),
                            Icon(Icons.arrow_forward_rounded, color: Colors.white,)
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  onTap: () {},
                ),
              ),
              const SizedBox(height: 32),
            ]),
          ),
        ],
      ),
    );
  }

  Container buildCardScheduleClasses() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Row(
                children: [
                  LabelTextUtil(
                    text: 'Subject Verb Agreement',
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              BodyTextUtil(
                text: 'January 11, 2026',
                size: BodySize.small,
                textColor: Colors.grey,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              Row(
                children: [
                  LabelTextUtil(text: '09:30 AM', size: LabelSize.medium),
                ],
              ),
              BodyTextUtil(
                text: 'Details',
                size: BodySize.small,
                textColor: Colors.blue,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
