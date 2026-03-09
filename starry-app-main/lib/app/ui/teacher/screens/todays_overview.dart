import 'package:flutter/material.dart';
import 'package:starry_app/core/components/containers/component_container_rounded.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';

class TodaysOverview extends StatelessWidget {
  const TodaysOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Dimension.of(context).paddingScreenHorizontal,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 30),
          const TitleTextUtil(text: "Today's Overview"),
          GridView.builder(
            padding: const EdgeInsets.only(top: 30),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: todayOverviewButton.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 10,
              childAspectRatio: 0.9,
            ),
            itemBuilder: (context, index) {
              final button = todayOverviewButton[index];
              return buttonOverview(
                icon: button.icon,
                title: button.title,
                value: button.value,
                onTap: button.onTap,
              );
            },
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  ComponentContainerRounded buttonOverview({
    required String title,
    required String value,
    required VoidCallback onTap,
    required IconData icon,
  }) {
    return ComponentContainerRounded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentContainerRounded(
            color: Colors.blue.withAlpha(30),
            borderRasius: 100,
            paddingH: 10,
            paddingV: 10,
            child: Icon(icon, size: 18),
          ),
          const SizedBox(height: 20),
          LabelTextUtil(text: title, textColor: Colors.grey),
          const SizedBox(height: 20),
          DisplayTextUtil(text: value),
        ],
      ),
    );
  }
}

class DashboardButton {
  final String title;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  DashboardButton({
    required this.title,
    required this.value,
    required this.icon,
    required this.onTap,
  });
}

final List<DashboardButton> todayOverviewButton = [
  DashboardButton(
    title: "Task \nto review",
    value: "6",
    icon: Icons.reviews,
    onTap: () {
      appLogger.i(1);
    },
  ),
  DashboardButton(
    title: "Upcoming \nClasses",
    value: "6",
    icon: Icons.class_,
    onTap: () {
      appLogger.i(1);
    },
  ),
  DashboardButton(
    title: "Unread \nMessages",
    value: "0",
    icon: Icons.message,
    onTap: () {
      appLogger.i(1);
    },
  ),
  DashboardButton(
    title: "Video \nConferences",
    value: "3",
    icon: Icons.videocam_rounded,
    onTap: () {
      appLogger.i(1);
    },
  ),
];
