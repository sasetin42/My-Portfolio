import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/components/component_course_level.dart';
import 'package:starry_app/core/components/avatar.dart';
import 'package:starry_app/core/components/padding.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';
import 'package:starry_app/features/course/ui/bloc/course_bloc.dart';

class AllCoursesScreen extends StatefulWidget {
  const AllCoursesScreen({super.key});

  @override
  State<AllCoursesScreen> createState() => _AllCoursesScreenState();
}

class _AllCoursesScreenState extends State<AllCoursesScreen> {
  CourseLevel? selectedLevel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FD),
      body: BlocBuilder<CourseBloc, CourseState>(
        builder: (context, state) {
          final filteredCourses = selectedLevel == null
              ? state.availableClasses
              : state.availableClasses
                    .where((c) => c.level == selectedLevel)
                    .toList();

          return SafeArea(
            child: CustomScrollView(
              slivers: [
                const SliverAppBar(automaticallyImplyLeading: true),
                SliverToBoxAdapter(
                  child: Container(
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(width: 0.0, height: 16),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: Dimension.of(
                              context,
                            ).paddingScreenHorizontal,
                          ),
                          child: const DisplayTextUtil(
                            text: 'Discover\nStarry Courses',
                            fontWeight: FontWeight.w700,
                            maxLines: 2,
                          ),
                        ),
                        const SizedBox(width: 0.0, height: 24),
                      ],
                    ),
                  ),
                ),
                SliverPersistentHeader(
                  pinned: true,
                  delegate: StickyHeaderDelegate(
                    height: 130,
                    child: Container(
                      color: const Color(0xFFF6F6FD),
                      child: Column(
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 10.0),
                            child: SeachBar(),
                          ),

                          FilterCourses(
                            state: state,
                            selectedLevel: selectedLevel,
                            onSelected: (level) {
                              setState(() {
                                selectedLevel = level;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Use SliverList.builder for dynamic content
                SliverList.builder(
                  itemCount: filteredCourses.length,

                  itemBuilder: (context, index) {
                    final course = filteredCourses[index];

                    return Padding(
                      padding: const EdgeInsetsGeometry.only(bottom: 20),
                      child: card(
                        context,
                        title: course.title,
                        teacherName: course.teacher.fullName,
                        level: course.level,
                        headerImgAsset: course.headerUrl,
                        avatarUrlAsset: course.teacher.avatarUrl,
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget card(
    BuildContext context, {
    required String title,
    String? description,
    required String teacherName,
    required CourseLevel level,
    required String headerImgAsset,
    required String avatarUrlAsset,
  }) {
    return ComponentButtonScale(
      onTap: () {
        context.push(StudentRoutes.courseRoutesHelper("4"));
      },
      child: PaddingComponent(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(20), 
                blurRadius: 10, 
                offset: const Offset(0, 4)
              )
            ]
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(14),
                  child: SizedBox(
                    width: double.infinity,
                    height: 140,
                    child: Image.asset(headerImgAsset, fit: BoxFit.cover),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TitleTextUtil(text: title, fontWeight: FontWeight.w700),
                  IconButton(
                    onPressed: () {},
                    style: ButtonStyle(
                      padding: const WidgetStatePropertyAll(EdgeInsets.all(4)),
                      // shape: WidgetStatePropertyAll(
                      //   RoundedRectangleBorder(
                      //     borderRadius: BorderRadius.circular(
                      //       8,
                      //     ), // adjust corner radius
                      //   ),
                      // ),
                      backgroundColor: WidgetStatePropertyAll(
                        Colors.blueAccent.withAlpha(16),
                      ),
                    ),
                    icon: const Icon(
                      Icons.bookmark_border_rounded,
                      color: Colors.blueAccent,
                      size: 18,
                    ),
                  ),
                ],
              ),
              ComponentCourseLevel(courseLevel: level),
              const SizedBox(width: 0.0, height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  AvatarComponent(
                    assetPath: avatarUrlAsset,
                    radius: 32,
                    borderColor: Colors.grey.shade300,
                  ),
                  const SizedBox(width: 10, height: 0.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LabelTextUtil(
                        text: 'Teacher',
                        fontWeight: FontWeight.w700,
                        size: LabelSize.medium,

                        textColor: Colors.grey.shade300,
                      ),
                      TitleTextUtil(
                        text: teacherName,
                        fontWeight: FontWeight.w700,
                        size: TitleSize.medium,
                        textColor: Colors.black54,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const LabelTextUtil(
                    text: 'View to enroll',
                    textColor: Colors.blueAccent,
                    fontWeight: FontWeight.w400,
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.blueAccent.withAlpha(60),
                    size: 18,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Create a delegate for the persistent header
class StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  final double height;

  StickyHeaderDelegate({required this.child, this.height = 120});

  @override
  double get minExtent => height; // Adjust based on your SearchBar + FilterCourses height

  @override
  double get maxExtent => height; // Same as minExtent for fixed height

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(StickyHeaderDelegate oldDelegate) {
    return false;
  }
}

class FilterCourses extends StatelessWidget {
  final CourseState state;
  final CourseLevel? selectedLevel;

  final Function(CourseLevel?) onSelected;

  const FilterCourses({
    super.key,
    this.selectedLevel,
    required this.onSelected,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    final filters = [null, ...CourseLevel.values];

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: Dimension.of(context).paddingScreenHorizontal,
        ),
        child: Wrap(
          direction: Axis.horizontal,
          spacing: 10,
          children: filters.map((level) {
            final isAll = level == null;
            final isSelected = selectedLevel == level;

            final count = isAll
                ? state.availableClasses.length
                : state.countCourseByLevel(level).toInt();

            final chipLabel = isAll
                ? 'All'
                : level.name[0].toUpperCase() + level.name.substring(1);
            return ChoiceChip(
              avatarBorder: Border.all(width: 3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(60),
                side: BorderSide.none,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              label: Row(
                children: [
                  LabelTextUtil(
                    text: chipLabel,
                    isOnInverseSurface: isSelected ? true : false,
                    fontWeight: isSelected ? FontWeight.w700 : null,
                  ),
                  // Text(filter),
                  const SizedBox(width: 8),
                  Container(
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected
                          ? Colors.white
                          : const Color.fromARGB(255, 241, 241, 241),
                    ),
                    alignment: Alignment.center,
                    child: LabelTextUtil(
                      text: '$count',
                      size: LabelSize.medium,
                      fontWeight: FontWeight.w600,
                      isOnInverseSurface: false,
                    ),
                  ),
                ],
              ),
              selected: isSelected,
              side: BorderSide.none,
              showCheckmark: false,
              selectedColor: AppColors.navyBlue,

              onSelected: (_) => onSelected(isSelected ? null : level),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class SeachBar extends StatefulWidget {
  const SeachBar({super.key});

  @override
  State<SeachBar> createState() => _SeachBarState();
}

class _SeachBarState extends State<SeachBar> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Dimension.of(context).paddingScreenHorizontal,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            const BoxShadow(
              color: Color.fromARGB(31, 72, 72, 72),
              blurRadius: 5,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: AppColors.navyBlue),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                onChanged: (value) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  hintText: "Search...",
                  border: InputBorder.none,
                  suffixIcon: _controller.text.isNotEmpty
                      ? ComponentButtonScale(
                          onTap: () {
                            _controller.clear();
                            _focusNode.unfocus();
                            setState(() {});
                          },
                          child: const Icon(
                            Icons.close_rounded,
                            color: Colors.black,
                            size: 16,
                          ),
                        )
                      : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
