import 'package:flutter/material.dart';
import 'package:starry_app/dependencies/dependencies_dev.dart';
import 'package:starry_app/features/about_teacher/ui/bloc/teacher_bloc.dart';
import 'package:starry_app/features/course/ui/available_classes.dart';
import 'package:starry_app/features/account/ui/bloc/user_bloc.dart';
import 'package:starry_app/features/account/ui/widgets/home_screen_app_bar.dart';
import 'package:starry_app/features/course/ui/bloc/course_bloc.dart';
import 'package:starry_app/features/course/ui/popular_courses.dart';
import 'package:starry_app/app/ui/student/screens/home_action_buttons.dart';

class HomeScreenStudent extends StatefulWidget {
  const HomeScreenStudent({super.key});

  @override
  State<HomeScreenStudent> createState() => _HomeScreenStudentState();
}

class _HomeScreenStudentState extends State<HomeScreenStudent> {
  @override
  void initState() {
    getit<UserBloc>().add(const UserEvent.loadUserData());
    getit<CourseBloc>().add(const CourseEvent.getAllCourses());
    getit<TeacherBloc>().add(const TeacherEvent.getAllTeacher());
    super.initState();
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
              const HomeActionButtons(),
              const SizedBox(height: 100),
              const AvailableClasses(),
              const SizedBox(height: 100),
              const PopularCourses(),
              const SizedBox(height: 60),
            ]),
          ),
        ],
      ),
    );
  }
}
