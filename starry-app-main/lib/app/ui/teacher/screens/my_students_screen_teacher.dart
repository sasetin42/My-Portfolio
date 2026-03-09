import 'package:flutter/material.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/components/component_avatar_user.dart';
import 'package:starry_app/core/components/component_padding.dart';
import 'package:starry_app/core/components/containers/component_container_rounded.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/utils/text.dart';

class MyStudentsScreenTeacher extends StatelessWidget {
  const MyStudentsScreenTeacher({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FD),
      body: CustomScrollView(
        slivers: [
          appBar(),
          SliverList(
            delegate: SliverChildListDelegate([
              const SizedBox(height: 16),
              const ComponentPadding(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Flexible(
                      child: ComponentContainerRounded(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 12,
                            offset: Offset(0, 8),
                          ),
                        ],
                        paddingH: 6,
                        paddingV: 6,
                        child: Icon(Icons.list, size: 24),
                      ),
                    ),
                    SizedBox(width: 10),
                    Flexible(
                      child: ComponentContainerRounded(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 12,
                            offset: Offset(0, 8),
                          ),
                        ],
                        paddingH: 6,
                        paddingV: 6,
                        child: Icon(Icons.view_compact, size: 24),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              // _cardStudent(),
            ]),
          ),
          SliverList.builder(
            itemCount: 4,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: _cardStudent(),
              );
            },
          ),
        ],
      ),
    );
  }

  ComponentPadding _cardStudent() {
    return ComponentPadding(
      child: ComponentButtonScale(
        onTap: () {},
        disableOpacity: true,
        child: const ComponentContainerRounded(
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: Offset(0, 8),
            ),
          ],
          child: Row(
            children: [
              ComponentAvatarUser(),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleTextUtil(text: "Calvin Nunez"),
                  LabelTextUtil(
                    text: "example@gmail.com",
                    textColor: Colors.grey,
                  ),
                ],
              ),
              Spacer(),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 18,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }

  SliverAppBar appBar() {
    return SliverAppBar(
      expandedHeight: 160,
      floating: false,
      pinned: true,
      automaticallyImplyLeading: true,
      titleSpacing: 6,
      centerTitle: false,

      // leading: IconButton(
      //   onPressed: () {
      //     // Scaffold.of(context).openDrawer();
      //   },
      //   icon: Icon(Icons.menu_rounded),
      //   color: Colors.white,
      // ),
      actions: [
        IconButton(
          onPressed: () {},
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
                            text: 'My',
                            size: HeadingSize.large,
                            fontWeight: FontWeight.w700,
                            isOnInverseSurface: true,
                            textColor: Colors.white54,
                          ),
                          DisplayTextUtil(
                            text: 'Enrolled Students',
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
}
