import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/features/course/ui/calendar_schedule.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/features/my_class/my_class_calendar.dart';
import 'package:starry_app/core/utils/text.dart';

class MyClass extends StatelessWidget {
  const MyClass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navyBlue,
      floatingActionButton: IconButton(
        onPressed: () {},

        color: Colors.black,
        icon: Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.add_rounded, color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 160,
              floating: false,
              pinned: true,
              automaticallyImplyLeading: true,
              titleSpacing: 6,
              centerTitle: false,

              // title: LabelTextUtil(text: 'Teachers', isOnInverseSurface: true),
              leading: IconButton(
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                icon: const Icon(Icons.menu_rounded),
                color: Colors.white,
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    context.push(StudentRoutes.notificationRoutesHelper('3'));
                  },
                  icon: const Icon(Icons.notifications_none, color: Colors.white),
                ),
              ],

              backgroundColor: AppColors.navyBlue,

              flexibleSpace: FlexibleSpaceBar(
                // titlePadding: E,
                // titlePadding: EdgeInsets.symmetric(horizontal: 0),
                centerTitle: false,
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.navyBlue, AppColors.navyBlue],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: const SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 16.0,
                        horizontal: 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  HeadingTextUtil(
                                    text: 'Your',
                                    size: HeadingSize.large,
                                    fontWeight: FontWeight.w700,
                                    isOnInverseSurface: true,
                                    textColor: Colors.white54,
                                  ),
                                  DisplayTextUtil(
                                    text: 'Course Schedule',
                                    fontWeight: FontWeight.w700,
                                    isOnInverseSurface: true,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                 
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    
                    MyClassCalendar(courses: sampleCourseSchedules),
                    const SizedBox(height: 26),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Wrap(
                          direction: Axis.horizontal,
                          alignment: WrapAlignment.center,
                          spacing: 16,
                          children: [
                            scheduleType(
                              color: Colors.green,
                              label: "Incoming",
                            ),
                            scheduleType(
                              color: const Color.fromARGB(255, 172, 111, 20),
                              label: "OnGoing",
                            ),
                            scheduleType(
                              color: const Color.fromARGB(255, 148, 15, 93),
                              label: "Holiday",
                            ),
                            scheduleType(
                              color: Colors.purple,
                              label: "Meeting",
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Empty sliver to fill remaining space
            SliverFillRemaining(
              hasScrollBody: false,
              fillOverscroll: true,
              child: Container(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Row scheduleType({required Color color, required String label}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        LabelTextUtil(
          text: label,
          fontWeight: FontWeight.w400,
          size: LabelSize.medium,
        ),
      ],
    );
  }

  Widget courseCard(VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: ComponentButtonScale(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            children: [
              Positioned.fill(
                child: Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(AssetsImage.courseBanner),
                    ),
                  ),
                ),
              ),
              // Gradient Overlay
              Positioned.fill(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black38, Colors.black38],
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: HeadingTextUtil(
                            text: 'Daily Conversational English',
                            isOnInverseSurface: true,
                            fontWeight: FontWeight.bold,
                            size: HeadingSize.small,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    TitleTextUtil(
                      text: 'December 10 - 20',
                      isOnInverseSurface: true,
                      size: TitleSize.medium,
                      textColor: Colors.white,
                    ),
                    SizedBox(height: 16),
                    LabelTextUtil(
                      text: 'Teacher',
                      isOnInverseSurface: true,
                      textColor: Colors.white54,
                    ),
                    TitleTextUtil(
                      text: 'Aldrin Pasno',
                      isOnInverseSurface: true,
                      size: TitleSize.medium,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

 

  Stack screenNoCoursesEnrolled() {
    return Stack(
      children: [
        // Background Image
        Positioned.fill(
          child: Image.asset(
            AssetsImage.bgTaskQuiz,
            fit: BoxFit.cover,
            width: 500,
            height: 500,
          ),
        ),

        // Main content
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 70,
                height: 70,
                child: Image.asset(AssetsImage.star),
              ),
              const SizedBox(height: 12),
              const BodyTextUtil(text: 'Enroll to a class to get started'),
              const SizedBox(height: 12),
              ComponentButtonScale(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 32,
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 23, 110, 182),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: const LabelTextUtil(
                    text: 'Join Class',
                    isOnInverseSurface: true,
                  ),
                ),
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}
