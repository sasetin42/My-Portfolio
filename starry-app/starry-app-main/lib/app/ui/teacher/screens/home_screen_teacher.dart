import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:starry_app/app/app_state/bloc/bloc/authentication_bloc.dart';
import 'package:starry_app/app/ui/teacher/screens/home_action_buttons_teacher.dart';
import 'package:starry_app/app/ui/teacher/screens/my_class_section_teacher.dart';
import 'package:starry_app/app/ui/teacher/screens/todays_overview.dart';
import 'package:starry_app/dependencies/dependencies_dev.dart';
import 'package:starry_app/features/account/ui/bloc/user_bloc.dart';
import 'package:starry_app/features/account/ui/widgets/home_screen_app_bar.dart';

class HomeScreenTeacher extends StatefulWidget {
  const HomeScreenTeacher({super.key});

  @override
  State<HomeScreenTeacher> createState() => _HomeScreenTeacherState();
}

class _HomeScreenTeacherState extends State<HomeScreenTeacher> {
  @override
  void initState() { 
    super.initState();
    final authState = context.read<AuthenticationBloc>().state;
    final userType = authState.maybeMap(
      authenticated: (value) => value.userType,
      orElse: () => null,
    );
    getit<UserBloc>().add(UserEvent.loadUserData(userType: userType));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FD),

      body: CustomScrollView(
        slivers: [
          const HomeScreenAppBar(),
          SliverList(
            delegate: SliverChildListDelegate([
              const SizedBox(height: 32),
              const HomeActionButtonsTeacher(),
              const TodaysOverview(),
              const MyClassSectionTeacher(),
            ]),
          ),
        ],
      ),
    );
  }
}
