import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/components/shimmer_box.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/features/account/ui/bloc/user_bloc.dart';
import 'package:starry_app/core/components/component_avatar_user.dart';
import 'package:starry_app/core/utils/greetings.dart';
import 'package:starry_app/core/utils/text.dart';

class HomeScreenAppBar extends StatelessWidget {
  const HomeScreenAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 160,
      floating: false,
      pinned: true,
      automaticallyImplyLeading: true,
      titleSpacing: 6,
      centerTitle: false,
      title: const TitleTextUtil(
        text: 'Starry Catch',
        isOnInverseSurface: true,
        fontWeight: FontWeight.bold,
      ),
      actions: [
        IconButton(
          onPressed: () {
            context.push(StudentRoutes.notificationRoutesHelper('3'));
          },
          icon: const Icon(Icons.notifications_none, color: Colors.white),
        ),
      ],
      leading: BlocBuilder<UserBloc, UserState>(
        builder: (context, state) {
          // 1. Determine the key based on user type
          // var currentKey = state.user?.appBarScaffoldKey;
          final GlobalKey<ScaffoldState>? currentKey = switch (state) {
            UserStateSuccess(:final user) => user.appBarScaffoldKey,
            UserStateLoading(:final cachedUser) =>
              cachedUser?.appBarScaffoldKey,
            UserStateError(:final cachedUser) => cachedUser?.appBarScaffoldKey,
            _ => null,
          };
          return IconButton(
            onPressed: () {
              debugPrint("Key being used: $currentKey");
              currentKey?.currentState?.openDrawer();
            },
            icon: const Icon(Icons.menu_rounded),
            color: Colors.white,
          );
        },
      ),

      backgroundColor: AppColors.navyBlue,

      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.navyBlue, AppColors.navyBlue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 16.0,
                horizontal: 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  BlocBuilder<UserBloc, UserState>(
                    builder: (context, state) {
                      return switch (state) {
                        UserStateLoading(:final cachedUser)
                            when cachedUser != null =>
                          contentDetails(user: cachedUser),
                        UserStateSuccess(:final user) => contentDetails(
                          user: user,
                        ),
                        UserStateError(:final cachedUser)
                            when cachedUser != null =>
                          contentDetails(user: cachedUser),
                        _ => _loadingStates(),
                      };
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Row contentDetails({required User user}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ComponentAvatarUser(type: AvatarType.cached, bytes: user.avatarBytes),

        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LabelTextUtil(
                text: getGreeting(),

                isOnInverseSurface: true,
                textColor: Colors.white54,
              ),

              HeadingTextUtil(
                text: user.fullName,
                fontWeight: FontWeight.w700,
                isOnInverseSurface: true,
                softWrap: false,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 32, height: 0.0),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LabelTextUtil(
              text: 'Points',
              // size: LabelSize.medium,
              // fontWeight: FontWeight.w700,
              isOnInverseSurface: true,
              textColor: Colors.white54,
            ),
            HeadingTextUtil(
              text: '300',
              fontWeight: FontWeight.w700,
              isOnInverseSurface: true,
            ),
          ],
        ),
      ],
    );
  }

  Row _loadingStates() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ShimmerBox(
          baseColor: Color.fromARGB(255, 33, 33, 78),
          highlightColor: Color.fromARGB(255, 91, 91, 161),
          widht: 48,
          height: 48,
          borderRadius: 60,
        ),

        SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShimmerBox(
                baseColor: Color.fromARGB(255, 33, 33, 78),
                highlightColor: Color.fromARGB(255, 91, 91, 161),
                widht: 48,
                height: 10,
                borderRadius: 8,
              ),
              SizedBox(width: 0, height: 4),
              ShimmerBox(
                baseColor: Color.fromARGB(255, 33, 33, 78),
                highlightColor: Color.fromARGB(255, 91, 91, 161),
                widht: double.infinity,
                height: 10,
                borderRadius: 8,
              ),
            ],
          ),
        ),
        SizedBox(width: 32, height: 0.0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShimmerBox(
              baseColor: Color.fromARGB(255, 33, 33, 78),
              highlightColor: Color.fromARGB(255, 91, 91, 161),
              widht: 48,
              height: 10,
              borderRadius: 8,
            ),
            SizedBox(width: 0, height: 6),
            ShimmerBox(
              baseColor: Color.fromARGB(255, 33, 33, 78),
              highlightColor: Color.fromARGB(255, 91, 91, 161),
              widht: 48,
              height: 10,
              borderRadius: 8,
            ),
          ],
        ),
      ],
    );
  }
}
