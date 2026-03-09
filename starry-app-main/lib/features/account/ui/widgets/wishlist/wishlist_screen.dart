import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/components/avatar.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/text.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FD),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const SliverAppBar(
              title: TitleTextUtil(text: 'Wishlist'),
              centerTitle: true,
              backgroundColor: Color(0xFFF6F6FD),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BodyTextUtil(
                      text: 'Hello, Student',
                      textColor: Colors.grey.shade600,
                    ),
                    const HeadingTextUtil(
                      text: 'Check out your saved \ncourses below!',
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(height: 32),
                    const HeadingTextUtil(
                      text: 'Favorite Courses',
                      size: HeadingSize.small,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SizedBox(
                    height: 300,
                    child: ListView.builder(
                      itemCount: 10,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 10.0),
                          child: favoriteCoursesCard(context),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    const HeadingTextUtil(
                      text: 'Favorite Teacher',
                      size: HeadingSize.small,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 20),
                    favoriteTeacherCard(context),
                    favoriteTeacherCard(context),
                    favoriteTeacherCard(context),
                    favoriteTeacherCard(context),
                    favoriteTeacherCard(context),
                    const SizedBox(height: 100),
                    
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget favoriteCoursesCard(BuildContext context) {
    return Stack(
      children: [
        ComponentButtonScale(
          onTap: () {
            context.push(StudentRoutes.courseRoutesHelper("4"));
          },
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10),
            child: Container(
              width: 240,
              decoration: const BoxDecoration(color: Colors.white),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(16),
                    child: SizedBox(
                      height: 200,
                      width: double.infinity,
                      child: Image.asset(
                        ImageCourseHeader.arts,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 16.0,
                      horizontal: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const TitleTextUtil(
                          text: 'Introduction to arts',
                          fontWeight: FontWeight.bold,
                        ),
                        const SizedBox(width: 0.0, height: 4),
                      
                        Row(
                          children: [
                            TitleTextUtil(
                              text: 'by ',
                              size: TitleSize.small,
                              textColor: Colors.grey.shade400,
                            ),
                            const TitleTextUtil(
                              text: 'John Doe',
                              size: TitleSize.small,
                              fontWeight: FontWeight.w600,
                              textColor: Colors.grey,
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Icon(Icons.arrow_forward_rounded, color: Colors.grey.shade200,),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: ComponentButtonScale(
            onTap: () {},
            child: const CircleAvatar(
              backgroundColor: Colors.black12,
              radius: 18,
              child: Icon(Icons.bookmark, size: 18),
            ),
          ),
        ),
      ],
    );
  }

  Widget favoriteTeacherCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: () {
            context.push(StudentRoutes.teacherDetailsRoutesHelper("2"));
          },
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 14,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AvatarComponent(
                      radius: 50,
                      borderColor: Colors.grey,
                      assetPath: ImageTeacherAvatar.teacher6,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TitleTextUtil(
                            text: 'Aldrin Pasno',
                            size: TitleSize.medium,
                            fontWeight: FontWeight.w600,
                          ),
                          SizedBox(width: 0.0, height: 2),
                          BodyTextUtil(
                            text: 'English Teacher',
                            overflow: TextOverflow.clip,
                            textColor: Color.fromARGB(255, 140, 140, 140),
                            size: BodySize.medium,
                            maxLines: 2,
                          ),
                          SizedBox(width: 0.0, height: 2),
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 14),
                              BodyTextUtil(
                                text: '4.4',
                                overflow: TextOverflow.clip,
                                textColor: Color.fromARGB(
                                  255,
                                  140,
                                  140,
                                  140,
                                ),
                                size: BodySize.medium,
                                maxLines: 2,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 6,
                right: 6,
                child: IconButton(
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
                      Colors.grey.shade100,
                    ),
                  ),
                  icon: const Icon(Icons.favorite, color: Colors.red, size: 18,),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
