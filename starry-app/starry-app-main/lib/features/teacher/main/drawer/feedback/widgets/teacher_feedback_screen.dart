import 'package:flutter/material.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/components/appbar/app_bar_util.dart';
import 'package:starry_app/core/components/buttons/button_icon.dart';
import 'package:starry_app/core/components/card_util.dart';
import 'package:starry_app/core/components/circle_profile_avatar.dart';
import 'package:starry_app/core/utils/text.dart';

class TeacherFeedbackScreen extends StatelessWidget {
  const TeacherFeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // drawer: MainDrawerTeacher(currentRoute: TeacherRoutes.feedback),
      appBar: AppBarUtil(
        // heightAppBar: 60,
        title: const TitleTextUtil(
          text: 'Student Feedback',
          fontWeight: FontWeight.w700,
        ),
        titleSpacing: 0,

        leading: Builder(
          builder: (context) {
            return IconButton(
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              icon: const Icon(Icons.menu_rounded),
            );
          },
        ),
        actionPaddingH: 16,
        actions: [
          InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(40),
            child: const CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.lightBlueContainer,
              child: Text(
                "S",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            FeedBackCard(),
            FeedBackCard(),
            FeedBackCard(),
            FeedBackCard(),
          ],
        ),
      ),
    );
  }
}

class FeedBackCard extends StatefulWidget {
  const FeedBackCard({super.key});

  @override
  State<FeedBackCard> createState() => _FeedBackCardState();
}

class _FeedBackCardState extends State<FeedBackCard> {
  
  bool expand = false;

  void _showDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black54, // dark overlay
      builder: (context) {
        return Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Material(
              color: Colors.transparent, // transparent around the card
              child: CardUtil(
                isButton: false,
                borderRadius: 16,
                color: const Color(0xFFF6F6F6),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth:
                          400, // optional, prevents it from being too wide
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min, // 👈 important
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                CircleProfileAvatar(),
                                SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TitleTextUtil(
                                      text: 'Username',
                                      fontWeight: FontWeight.w700,
                                    ),
                                    BodyTextUtil(text: 'Learning Algebra'),
                                    SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.star_rounded,
                                          color: Colors.amber,
                                          size: 20,
                                        ),
                                        Icon(
                                          Icons.star_rounded,
                                          color: Colors.amber,
                                          size: 20,
                                        ),
                                        Icon(
                                          Icons.star_rounded,
                                          color: Colors.amber,
                                          size: 20,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                HeadingTextUtil(
                                  text: '5.5',
                                  fontWeight: FontWeight.w700,
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(
                          height: 1,
                          width: double.infinity,
                          color: const Color.fromARGB(176, 223, 223, 223),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(top: 12.0),
                          child: BodyTextUtil(
                            size: BodySize.medium,
                            text:
                                "This course covers basic algebra concepts, including variables, equations, and graphs. "
                                "You'll learn how to solve algebraic expressions and apply them to real-world problems.",
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14.0),
      child: Row(
        children: [
          Expanded(
            child: CardUtil(
              elevation: 1.5,
              isButton: true,
              onTap: _showDialog,
              borderRadius: 16,
              color: const Color(0xFFFFFFFF),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          CircleProfileAvatar(),
                          SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TitleTextUtil(
                                text: 'Username',
                                fontWeight: FontWeight.w700,
                              ),
                              BodyTextUtil(text: 'Learning Algebra'),
                              SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    Icons.star_rounded,
                                    color: Colors.amber,
                                    size: 20,
                                  ),
                                  Icon(
                                    Icons.star_rounded,
                                    color: Colors.amber,
                                    size: 20,
                                  ),
                                  Icon(
                                    Icons.star_rounded,
                                    color: Colors.amber,
                                    size: 20,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),

                      Column(
                        children: [
                          const HeadingTextUtil(
                            text: '5.5',
                            fontWeight: FontWeight.w700,
                          ),
                          const SizedBox(height: 12),
                          ComponentButtonIcon(
                            onTap: () {
                              setState(() => expand = !expand);
                            },
                            iconData: expand
                                ? Icons.keyboard_arrow_down_rounded
                                : Icons.arrow_forward_ios_rounded,
                            iconSize: expand ? 20 : 14,
                            colorBtn: Colors.transparent,
                            paddingHorizontal: 8,
                            paddingVertical: 8,
                            borderRadius: 20,
                          ),
                        ],
                      ),
                    ],
                  ),
                  AnimatedCrossFade(
                    firstChild: const SizedBox.shrink(),
                    secondChild: Column(
                      children: [
                        const SizedBox(height: 16),
                        Container(
                          height: 1,
                          width: double.infinity,
                          color: const Color.fromARGB(176, 223, 223, 223),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(top: 12.0),
                          child: BodyTextUtil(
                            size: BodySize.medium,
                            text:
                                "This course covers basic algebra concepts, including variables, equations, and graphs. "
                                "You'll learn how to solve algebraic expressions and apply them to real-world problems.",
                          ),
                        ),
                      ],
                    ),
                    crossFadeState: expand
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 250),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
