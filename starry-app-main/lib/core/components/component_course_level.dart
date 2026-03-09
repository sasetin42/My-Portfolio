import 'package:flutter/material.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/core/utils/text.dart';



class ComponentCourseLevel extends StatelessWidget {
  const ComponentCourseLevel({super.key, required this.courseLevel});

  final CourseLevel courseLevel;

  @override
  Widget build(BuildContext context) {
    final String displayName =
        courseLevel.name[0].toUpperCase() + courseLevel.name.substring(1);

    // Color color;
    // switch (courseLevel) {
    //   case CourseLevel.beginner:
    //     color = Colors.green;
    //   case CourseLevel.intermediate:
    //     color = Colors.orange;
    //   case CourseLevel.advanced:
    //     color = Colors.red;
    // }
    final color = switch (courseLevel) {
      CourseLevel.beginner => Colors.green,
      CourseLevel.intermediate => Colors.orange,
      CourseLevel.advanced => Colors.red,
    };
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withAlpha(32),
        borderRadius: BorderRadius.circular(10),
        border: BoxBorder.all(strokeAlign: 1, color: color),
      ),
      child: LabelTextUtil(
        text: displayName,
        textColor: color,
        size: LabelSize.medium,
      ),
    );
  }
}
