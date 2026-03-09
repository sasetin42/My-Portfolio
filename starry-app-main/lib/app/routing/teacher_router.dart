import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/routing/teacher_routes.dart';
import 'package:starry_app/app/ui/teacher/screens/account_screen_teacher.dart';
import 'package:starry_app/app/ui/teacher/screens/home_screen_teacher.dart';
import 'package:starry_app/app/ui/teacher/screens/my_class_screen_teacher.dart';
import 'package:starry_app/app/ui/teacher/screens/my_course_screen_teacher.dart';
import 'package:starry_app/app/ui/teacher/screens/my_students_screen_teacher.dart';
import 'package:starry_app/app/ui/teacher/shell/main_layout_teacher.dart';
import 'package:starry_app/core/themes/transitions.dart';
import 'package:starry_app/features/course/ui/add_new_course_screen.dart';

final List<RouteBase> teacherRouter = [
  StatefulShellRoute.indexedStack(
    pageBuilder: (context, state, navigationShell) {
      return AppTransitions.buildPageWithSlideTransition(
        durationMilliseconds: 300,
        context: context,
        state: state,
        child: MainLayoutTeacher(
          key: teacherBottomNavKey,
          state: state,
          navigationShell: navigationShell,
        ),
      );
    },
    branches: [
      
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: TeacherRoutes.dashboard,
            builder: (context, state) => const HomeScreenTeacher(
              key: ValueKey('teacher-dashboard'),
            ),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: TeacherRoutes.myStudent,
            builder: (context, state) => const MyStudentsScreenTeacher(
              key: ValueKey('teacher-mystudent'),
            ),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: TeacherRoutes.myClass,
            builder: (context, state) => const MyClassScreenTeacher(
              key: ValueKey('teacher-myclass'),
            ),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: TeacherRoutes.myCourse,
            builder: (context, state) => const MyCourseScreenTeacher(
              key: ValueKey('teacher-mycourse'),
            ),
          ),
        ],
      ),
      
      
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: TeacherRoutes.account,
            builder: (context, state) => const AccountScreenTeacher(
              key: ValueKey('teacher-account'),
            ),
          ),
        ],
      ),
    ],
  ),

  GoRoute(
    path: TeacherRoutes.addNewCourse,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        durationMilliseconds: 300,
        context: context,
        state: state,
        child: const AddNewCourseScreen(),
      );
    },
  ),

];
