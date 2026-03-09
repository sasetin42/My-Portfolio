import 'package:flutter/material.dart';
import 'package:starry_app/core/components/component_padding.dart';
import 'package:starry_app/core/components/containers/component_container_rounded.dart';
import 'package:starry_app/core/utils/text.dart';

class MyClassSectionTeacher extends StatelessWidget {
  const MyClassSectionTeacher({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComponentPadding(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleTextUtil(text: "My Class"),
          SizedBox(height: 30),
          ComponentContainerRounded(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LabelTextUtil(text: "English Communication"),
                      TitleTextUtil(text: "Course will start Soon"),
                    ],
                  ),
                ),
                ComponentContainerRounded(
                  color: Colors.grey,
                  child: SizedBox.square(dimension: 40),
                ),
              ],
            ),
          ),
          SizedBox(height: 80),
        ],
      ),
    );
  }
}
