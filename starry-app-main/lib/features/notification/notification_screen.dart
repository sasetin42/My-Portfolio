import 'package:flutter/material.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key, required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FD),
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            automaticallyImplyLeading: true,
            title: TitleTextUtil(
              text: 'Notifications',
              size: TitleSize.medium,
              fontWeight: FontWeight.bold,
            ),
            centerTitle: true,
            backgroundColor: Color(0xFFF6F6FD),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Dimension.paddingHorizontal,
                  vertical: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const TitleTextUtil(
                      text: 'Today',
                      fontWeight: FontWeight.w600,
                      size: TitleSize.small,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(height: 1, color: Colors.grey.shade200),
                    ),
                  ],
                ),
              ),
              _notificationCard(),
              _notificationCard(),
              _notificationCard(),
              _notificationCard(),
              _notificationCard(),
            ]),
          ),
        ],
      ),
    );
  }

  Padding _notificationCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Dimension.paddingHorizontal,
        vertical: 6
      ),
      child: Material(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade100,
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(
                      Icons.notifications_none_rounded,
                      color: Colors.green,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const TitleTextUtil(
                        text: 'Reminder for your class',
                        size: TitleSize.medium,
                        fontWeight: FontWeight.w600,
                      ),
                      const SizedBox(height: 4),
                      BodyTextUtil(
                        text:
                            'Lorem Ipsum is simply dummy text of the printing',
                        size: BodySize.small,
                        textColor: Colors.grey.shade500,
                      ),
                    ],
                  ),
                ),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    LabelTextUtil(
                      text: '9min ago',
                      fontWeight: FontWeight.w500,
                      size: LabelSize.medium,
                    ),
                    SizedBox.shrink(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
