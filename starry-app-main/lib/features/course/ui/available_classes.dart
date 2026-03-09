import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/components/avatar.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/text.dart';
import 'package:starry_app/core/components/component_section_title.dart';
import 'package:starry_app/features/course/ui/bloc/course_bloc.dart';

class AvailableClasses extends StatefulWidget {
  const AvailableClasses({super.key});

  @override
  State<AvailableClasses> createState() => _AvailableClassesState();
}

class _AvailableClassesState extends State<AvailableClasses> {
  final CardSwiperController controller = CardSwiperController();
  int frontCardIndex = 0;
  int currentCardIndex = 0;
  int? lastSwipeCardIndex;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CourseBloc, CourseState>(
      builder: (context, state) {
        final allCourses = state.availableClasses;
        final cardsToShow = allCourses.length >= 3
            ? 3
            : allCourses.length.clamp(1, 3);

        return allCourses.isEmpty
            ? const SizedBox.shrink()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ComponentSectionTitle(
                    context: context,
                    title: 'Available Classes',
                    onTap: () {},
                    labelExpandContent: 'View All',
                  ),
                  const SizedBox(height: 8),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Column(
                        children: [
                          SizedBox(
                            height: 400,
                            child: CardSwiper(
                              controller: controller,
                              cardsCount: allCourses.length,
                              numberOfCardsDisplayed: allCourses.length > 1
                                  ? cardsToShow
                                  : 1,
                              showBackCardOnUndo: allCourses.length > 1,

                              maxAngle: 60,
                              onSwipe:
                                  (previousIndex, currentIndex, direction) {
                                    appLogger.i('card swipe');
                                    setState(() {
                                      currentCardIndex = currentIndex!;
                                      lastSwipeCardIndex = previousIndex;
                                    });
                                    return true;
                                  },
                              onUndo: (previousIndex, currentIndex, direction) {
                                appLogger.i('card undo');
                                setState(() {
                                  currentCardIndex = currentIndex;
                                  lastSwipeCardIndex = previousIndex;
                                });
                                return true;
                              },
                              backCardOffset: const Offset(0, 40),
                              scale: 0.85,
                              threshold: 80,
                              undoDirection: UndoDirection.right,
                              padding: const EdgeInsetsGeometry.symmetric(
                                vertical: 4,
                                horizontal: 16,
                              ),
                              cardBuilder:
                                  (
                                    context,
                                    index,
                                    horizontalOffsetPercentage,
                                    verticalOffsetPercentage,
                                  ) {
                                    final course = allCourses[index];

                                    return buildCard(
                                      courseId: course.courseId,
                                      title: course.title,
                                      teacherName: course.teacher.fullName,
                                      avatarUrl: course.teacher.avatarUrl,
                                      price: course.price,
                                      schedule: course.schedule,
                                    );
                                  },
                            ),
                          ),
                        ],
                      ),
                      if (currentCardIndex != 0)
                        Positioned(
                          top: -10,
                          right: 16,

                          child: ComponentButtonScale(
                            onTap: controller.undo,
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: const BoxDecoration(
                                color: Color.fromARGB(255, 101, 109, 165),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.rotate_left_sharp,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      if (allCourses.length > 1)
                        Positioned(
                          bottom: -40,
                          right: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 4,
                              horizontal: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withAlpha(50),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${currentCardIndex + 1}/${allCourses.length}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              );
      },
    );
  }

  Widget buildCard({
    required int courseId,
    required String title,
    required String teacherName,
    required String avatarUrl,
    required double price,
    List<DateTime?>? schedule,
  }) {
    return ComponentButtonScale(
      onTap: () {
        context.push(StudentRoutes.courseRoutesHelper('15'));
      },
      disableOpacity: true,
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF919191).withValues(alpha: 0.2),
              spreadRadius: 3,
              blurRadius: 7,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.navyBlue,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF919191).withValues(alpha: 0.2),
                    spreadRadius: 3,
                    blurRadius: 7,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 26.0,
                  horizontal: 26,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const LabelTextUtil(
                                text: 'Course Title',
                                fontWeight: FontWeight.w700,
                                size: LabelSize.medium,
                                isOnInverseSurface: true,
                                textColor: Colors.white54,
                              ),
                              TitleTextUtil(
                                text: title,
                                fontWeight: FontWeight.w700,
                                isOnInverseSurface: true,
                                maxLines: 1,
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                customFontSize: 22,
                              ),
                              const SizedBox(width: 0.0, height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  AvatarComponent(assetPath: avatarUrl),
                                  const SizedBox(width: 10, height: 0.0),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const LabelTextUtil(
                                        text: 'Teacher',
                                        fontWeight: FontWeight.w700,
                                        size: LabelSize.medium,
                                        isOnInverseSurface: true,
                                        textColor: Colors.white54,
                                      ),
                                      TitleTextUtil(
                                        text: teacherName,
                                        fontWeight: FontWeight.w700,
                                        size: TitleSize.medium,
                                        isOnInverseSurface: true,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 0.0, height: 22),
                    Material(
                      color: Colors.white12,
                      borderRadius: BorderRadius.circular(20),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 16.0,
                          horizontal: 16,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(right: 4.0),
                                  child: Icon(
                                    Icons.calendar_month_rounded,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                                TitleTextUtil(
                                  text: 'Schedule',
                                  textColor: Colors.white,
                                  size: TitleSize.medium,
                                  fontWeight: FontWeight.bold,
                                ),
                              ],
                            ),
                            const SizedBox(width: 0.0, height: 16),
                            Row(
                              children: (schedule ?? [])
                                  .whereType<DateTime>()
                                  .map(
                                    (date) => Padding(
                                      padding: const EdgeInsets.only(
                                        right: 8.0,
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          // shape: BoxShape.circle,
                                          color: Colors.white12,
                                        ),
                                        child: Column(
                                          children: [
                                            LabelTextUtil(
                                              text: monthShort(date),
                                              textColor: Colors.white60,
                                              fontWeight: FontWeight.w700,
                                              size: LabelSize.medium,
                                            ),
                                            TitleTextUtil(
                                              text: dayNumber(date),
                                              textColor: Colors.white,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Material(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 16,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget>[
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LabelTextUtil(
                          text: 'Points',
                          textColor: Colors.black26,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            LabelTextUtil(
                              text: '300',
                              textColor: AppColors.navyBlue,
                              customFontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(width: 14, height: 0.0),
                    Expanded(
                      flex: 2,
                      child: ComponentButtonScale(
                        onTap: () {},
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 10.0,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.navyBlue,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 18,
                                  color: Colors.transparent,
                                ),
                                LabelTextUtil(
                                  text: 'View to Enroll',
                                  customFontSize: 16,
                                  textColor: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                                Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10, height: 0.0),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.bookmark_border_rounded,
                        color: AppColors.navyBlue,
                      ),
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
}

String monthShort(DateTime date) => DateFormat.MMM().format(date);
String dayNumber(DateTime date) => DateFormat.d().format(date);
