import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/components/avatar.dart';
import 'package:starry_app/core/components/padding.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';
import 'package:starry_app/features/about_teacher/ui/bloc/teacher_bloc.dart';

class TeacherModuleScreen extends StatelessWidget {
  const TeacherModuleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FD),
      body: CustomScrollView(
        slivers: [
          sliverAppBar(context),
          teacherWithScheduleCarousel(context),
          SliverList(
            delegate: SliverChildListDelegate([
              PaddingComponent(
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        onChanged: (value) {
                          // call search logic here
                          // e.g. searchTeachers(value)
                        },

                        decoration: InputDecoration(
                          hintText: 'Search teacher by Name',
                          isDense: true,
                          prefixIcon: Icon(
                            Icons.search,
                            color: AppColors.bluedark.withAlpha(100),
                          ),

                          hintStyle: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade500,
                          ),

                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: AppColors.bluedark),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: AppColors.bluedark.withAlpha(100),
                            ),
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      style: ButtonStyle(
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              8,
                            ), // adjust corner radius
                          ),
                        ),
                        backgroundColor: const WidgetStatePropertyAll(
                          AppColors.bluedark,
                        ),
                      ),
                      icon: Transform.rotate(
                        angle: pi / 2,
                        child: const Icon(
                          Icons.compare_arrows_rounded,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      style: ButtonStyle(
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              8,
                            ), // adjust corner radius
                          ),
                        ),
                        backgroundColor: const WidgetStatePropertyAll(
                          AppColors.bluedark,
                        ),
                      ),
                      icon: const Icon(
                        Icons.filter_list_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ]),
          ),
          BlocBuilder<TeacherBloc, TeacherState>(
            builder: (context, state) {
              final teachers = state.allTeachers;

              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 32),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final teacher = teachers[index];
                    return buildTeacherContainer(
                      context,
                      fullName: teacher.fullName,
                      avatarUrl: teacher.avatarUrl,
                    );
                  }, childCount: teachers.length),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  SliverToBoxAdapter teacherWithScheduleCarousel(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<TeacherBloc, TeacherState>(
        builder: (context, state) {
          final teachers = state.allTeachers;

          if (teachers.isEmpty) {
            return const SizedBox.shrink();
          }

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 32.0),
            child: SizedBox(
              height: 300,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(
                  horizontal: Dimension.of(context).paddingScreenHorizontal,
                ),
                itemCount: teachers.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final teacher = teachers[index];
            
                  return cardTeacherWithAvailableSched(
                    context,
                    name: teacher.fullName,
                    avatarUrl: teacher.avatarUrl,
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  ComponentButtonScale cardTeacherWithAvailableSched(
    BuildContext context, {
    required String name,
    required String avatarUrl,
  }) {
    return ComponentButtonScale(
      onTap: () {
        context.push(StudentRoutes.teacherDetailsRoutesHelper('4'));
      },
      child: Stack(
        children: [
          Container(
            width: 260,
            height: 300,
            margin: const EdgeInsets.only(right: 10),

            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black, Colors.transparent],
              ),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(avatarUrl),
              ),

              borderRadius: BorderRadius.circular(10),
            ),
          ),
          Container(
            width: 260,
            height: 300,
            margin: const EdgeInsets.only(right: 10),

            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black, Colors.transparent],
              ),

              borderRadius: BorderRadius.circular(10),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 10,
            child: Column(
              children: [
                TitleTextUtil(
                  text: name,
                  textColor: Colors.white,
                  size: TitleSize.medium,
                  fontWeight: FontWeight.bold,
                  customFontSize: 22,
                ),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_month_outlined,
                          color: Colors.white,
                          size: 16,
                        ),
                        SizedBox(width: 6, height: 0.0),
                        BodyTextUtil(
                          text: 'December 5, 2025',
                          isOnInverseSurface: true,
                          size: BodySize.medium,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.access_time, color: Colors.white, size: 16),
                        SizedBox(width: 6, height: 0.0),
                        BodyTextUtil(
                          text: '10:00 - 04:00',
                          isOnInverseSurface: true,
                          size: BodySize.medium,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  SingleChildScrollView old(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(10, (index) {
          return ComponentButtonScale(
            onTap: () {
              context.push(StudentRoutes.teacherDetailsRoutesHelper('4'));
            },
            child: Stack(
              children: [
                Container(
                  width: 260,
                  height: 300,
                  margin: const EdgeInsets.only(right: 10),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [Colors.black, Colors.transparent],
                    ),
                    image: const DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(ImageTeacherAvatar.teacher2),
                    ),

                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                Container(
                  width: 260,
                  height: 300,
                  margin: const EdgeInsets.only(right: 10),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [Colors.black, Colors.transparent],
                    ),

                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const Positioned(
                  bottom: 10,
                  left: 10,
                  child: Column(
                    children: [
                      TitleTextUtil(
                        text: 'Calvin Nunes',
                        textColor: Colors.white,
                        size: TitleSize.medium,
                        fontWeight: FontWeight.bold,
                        customFontSize: 22,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.calendar_month_outlined,
                                color: Colors.white,
                                size: 16,
                              ),
                              SizedBox(width: 6, height: 0.0),
                              BodyTextUtil(
                                text: 'December 5, 2025',
                                isOnInverseSurface: true,
                                size: BodySize.medium,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.access_time,
                                color: Colors.white,
                                size: 16,
                              ),
                              SizedBox(width: 6, height: 0.0),
                              BodyTextUtil(
                                text: '10:00 - 04:00',
                                isOnInverseSurface: true,
                                size: BodySize.medium,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  SliverAppBar sliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 160,
      floating: false,
      pinned: true,
      automaticallyImplyLeading: true,
      titleSpacing: 6,
      centerTitle: false,

      // title: LabelTextUtil(text: 'Teachers', isOnInverseSurface: true),
      leading: IconButton(
        onPressed: () {
          Scaffold.of(context).openDrawer();
        },
        icon: const Icon(Icons.menu_rounded),
        color: Colors.white,
      ),
      actions: [
        IconButton(
          onPressed: () {
            context.push(StudentRoutes.notificationRoutesHelper('3'));
          },
          icon: const Icon(Icons.notifications_none, color: Colors.white),
        ),
      ],

      backgroundColor: AppColors.navyBlue,

      flexibleSpace: FlexibleSpaceBar(
        // titlePadding: E,
        // titlePadding: EdgeInsets.symmetric(horizontal: 0),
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
                            text: 'Our',
                            size: HeadingSize.large,
                            fontWeight: FontWeight.w700,
                            isOnInverseSurface: true,
                            textColor: Colors.white54,
                          ),
                          DisplayTextUtil(
                            text: 'Starry Teachers',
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

  Widget buildTeacherContainer(
    BuildContext context, {
    required String fullName,
    required String avatarUrl,
    double? rating,
  }) {
    return ComponentButtonScale(
      onTap: () {
        context.push(StudentRoutes.teacherDetailsRoutesHelper('3'));
      },
      child: Padding(
        padding: Dimension.of(context).edgeInsetsHorizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AvatarComponent(
              assetPath: avatarUrl,
              radius: 50,
              borderColor: AppColors.bluedark.withAlpha(60),
            ),
            const SizedBox(width: 16, height: 0.0),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  border: BorderDirectional(
                    bottom: BorderSide(color: Colors.grey.shade100, width: 1),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TitleTextUtil(
                      text: fullName,
                      size: TitleSize.medium,
                      fontWeight: FontWeight.w600,
                      customFontSize: 18,
                    ),
                    const LabelTextUtil(
                      text: 'English - Arts',
                      textColor: Colors.grey,
                    ),

                    // LabelTextUtil(
                    //   text: '8 courses',
                    //   textColor: Colors.grey,
                    // ),
                    const SizedBox(width: 0.0, height: 6),
                    teacherRatings(rating: rating),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget teacherRatings({double? rating}) {
    return Row(
      children: [
        Stack(
          children: [
            Row(
              children: List.generate(5, (index) {
                return Icon(Icons.star, size: 16, color: Colors.grey.shade300);
              }),
            ),
            Row(
              children: List.generate(4, (index) {
                return const Icon(Icons.star, size: 16, color: Colors.amber);
              }),
            ),
          ],
        ),
        const SizedBox(width: 8, height: 0.0),
        LabelTextUtil(
          text: rating != null ? "$rating" : '',
          textColor: Colors.grey,
          size: LabelSize.medium,
        ),
      ],
    );
  }
}
