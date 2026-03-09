import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';

class MyClassList extends StatelessWidget {
  const MyClassList({super.key, this.date});

  final String? date;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bluedark,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              automaticallyImplyLeading: true,
              backgroundColor: Colors.transparent,
              leading: IconButton(
                onPressed: () {
                  context.pop();
                },
                icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
              ),
            ),

            // Task Overview Header
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: 32),
                  taskOverview(context),
                  const SizedBox(height: 32),
                ],
              ),
            ),

            // White Container with Courses
            SliverToBoxAdapter(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: Dimension.of(context).edgeInsetsHorizontal,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),
                      HeadingTextUtil(
                        text: 'My Courses',
                        fontWeight: FontWeight.bold,
                        size: HeadingSize.medium,
                      ),
                      SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),

            // Course Cards List
            // Course Cards List
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => Container(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Dimension.paddingHorizontal,
                    ),
                    child: courseCard(() {
                      context.push(
                        StudentRoutes.myClassDetailsRoutesHelper(date!, "10"),
                      );
                    }),
                  ),
                ),
                childCount: 10, // Number of courses
              ),
            ),

            // Bottom spacing
            SliverToBoxAdapter(
              child: Container(color: Colors.white, height: 20),
            ),
          ],
        ),
      ),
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

  ComponentButtonScale taskOverview(BuildContext context) {
    return ComponentButtonScale(
      onTap: () {},
      child: Padding(
        padding: Dimension.of(context).edgeInsetsHorizontal,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: Colors.blue.withAlpha(20), borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.calendar_month_outlined),
              ),
              const SizedBox(width: 10, height: 0.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeadingTextUtil(
                    text: DateFormat(
                      'MMMM d, yyyy',
                    ).format(DateTime.parse(date!.trim())),
                    fontWeight: FontWeight.bold,
                  ),
                  const SizedBox(height: 4),
                  const Row(
                    children: [
                      LabelTextUtil(
                        text: '3 Classes Assigned',
                        fontWeight: FontWeight.w600,
                        textColor: Colors.blue,
                      ),
                    ],
                  ),
                ],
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
