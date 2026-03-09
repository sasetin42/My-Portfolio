import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/text.dart';

class MyClassDetails extends StatelessWidget {
  const MyClassDetails({super.key, required this.classId, required this.date});

  final String classId;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF262448),
      // drawer: MainDrawerStudent(currentRoute: StudentRoutes.myClass),
      appBar: AppBar(
        backgroundColor: const Color(0xFF262448),
        leading: Builder(
          builder: (context) {
            return IconButton(
              onPressed: () {
                context.pop();
              },
              icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            );
          },
        ),
        title: TitleTextUtil(text: 'Course $classId', isOnInverseSurface: true),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.videocam_outlined, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert_rounded, color: Colors.white),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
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
                  const SizedBox(height: 24),
                  cardCourseContent(),
                  cardCourseContent(),
                  cardCourseContent(),
                  cardCourseContent(),
                  cardCourseContent(),
                  cardCourseContent(),
                  cardCourseContent(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget cardCourseContent() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: ComponentButtonScale(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Row(
            children: [
              CircleAvatar(
                backgroundColor: Color.fromARGB(255, 165, 104, 200),
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(Icons.book),
                ),
              ),
              SizedBox(width: 12, height: 0.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TitleTextUtil(
                      text: 'New material: Lesson 1: Introduction to arts',
                      size: TitleSize.medium,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(width: 0.0, height: 6),
                    BodyTextUtil(
                      text: 'Yesterday',
                      textColor: Colors.grey,
                      size: BodySize.medium,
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
}
