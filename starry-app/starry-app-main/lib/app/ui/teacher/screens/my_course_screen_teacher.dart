import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/routing/teacher_routes.dart';
import 'package:starry_app/core/components/chips/component_filter_course_level.dart';
import 'package:starry_app/core/components/textfield/component_search_field.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/utils/text.dart';

class MyCourseScreenTeacher extends StatelessWidget {
  const MyCourseScreenTeacher({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FD),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push(TeacherRoutes.addNewCourse);
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Course'),
        backgroundColor: AppColors.navyBlue,
        foregroundColor: Colors.white,
      ),
      body: CustomScrollView(
        slivers: [
          appBar(),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 10,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ComponentSearchField(
                    hintText: "Search Course",
                    onChanged: (value) {},
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: ComponentFilterCourseLevel(
              courses: [],
              selectedLevel: null,
              onSelected: (value) {},
              countByLevel: (level) {
                return 0;
              },
            ),
          ),

          SliverList.builder(
            itemCount: 3,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 6,
                ),
                child: Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(16)),
                ),
              );
            },
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  SliverAppBar appBar() {
    return SliverAppBar(
      expandedHeight: 160,
      floating: false,
      pinned: false,
      automaticallyImplyLeading: true,
      titleSpacing: 6,
      centerTitle: false,
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none, color: Colors.white),
        ),
      ],
      backgroundColor: AppColors.navyBlue,
      flexibleSpace: FlexibleSpaceBar(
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
                            text: 'My',
                            size: HeadingSize.large,
                            fontWeight: FontWeight.w700,
                            isOnInverseSurface: true,
                            textColor: Colors.white54,
                          ),
                          DisplayTextUtil(
                            text: 'Courses',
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
    );
  }
}
