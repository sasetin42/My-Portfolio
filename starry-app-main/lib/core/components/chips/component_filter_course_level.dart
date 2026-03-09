import 'package:flutter/material.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/utils/text.dart';

class ComponentFilterCourseLevel extends StatelessWidget {
  final List<dynamic> courses;
  final CourseLevel? selectedLevel;
  final Function(CourseLevel?) onSelected;

  // Generic function to count courses per level
  final int Function(CourseLevel level) countByLevel;

  const ComponentFilterCourseLevel({
    super.key,
    required this.courses,
    this.selectedLevel,
    required this.onSelected,
    required this.countByLevel,
  });

  @override
  Widget build(BuildContext context) {
    final filters = [null, ...CourseLevel.values];

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: 16, // or use Dimension.of(context).paddingScreenHorizontal
        ),
        child: Wrap(
          direction: Axis.horizontal,
          spacing: 10,
          children: filters.map((level) {
            final isAll = level == null;
            final isSelected = selectedLevel == level;

            final count = isAll
                ? courses.length
                : countByLevel(level);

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
                    isOnInverseSurface: isSelected,
                    fontWeight: isSelected ? FontWeight.w700 : null,
                  ),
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
