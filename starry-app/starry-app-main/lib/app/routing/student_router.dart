import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/core/themes/transitions.dart';
import 'package:starry_app/features/about_teacher/ui/teacher_details.dart';
import 'package:starry_app/features/about_teacher/ui/teacher_details_screen.dart';
import 'package:starry_app/features/jitsi/jitsi_meet_conference.dart';
import 'package:starry_app/features/account/ui/widgets/account_screen_student.dart';
import 'package:starry_app/features/help_support/get_help_screen.dart';
import 'package:starry_app/features/help_support/help_and_support_screen.dart';
import 'package:starry_app/features/help_support/support_ticket_screen.dart';
import 'package:starry_app/features/message/message_screen.dart';
import 'package:starry_app/features/account/ui/widgets/saved_files_screen.dart';
import 'package:starry_app/features/account/ui/widgets/edit_personal_details_screen.dart';
import 'package:starry_app/features/account/ui/widgets/settings_screen.dart';
import 'package:starry_app/features/account/ui/widgets/transaction_history/transaction_details_screen.dart';
import 'package:starry_app/features/account/ui/widgets/transaction_history/transaction_history_screen.dart';
import 'package:starry_app/features/payment/ui/add_points_screen.dart';
import 'package:starry_app/features/course/ui/all_courses_screen.dart';
import 'package:starry_app/features/course/ui/course_details_screen.dart';
import 'package:starry_app/features/course/ui/enrolled_courses.dart';
import 'package:starry_app/features/dashboard/dashboard_screen.dart';
import 'package:starry_app/features/notification/notification_screen.dart';
import 'package:starry_app/app/ui/student/screens/home_screen_student.dart';
import 'package:starry_app/app/ui/student/shell/main_layout.dart';
import 'package:starry_app/features/my_class/my_class_details.dart';
import 'package:starry_app/app/ui/student/screens/my_class.dart';
import 'package:starry_app/features/my_class/my_class_list.dart';
import 'package:starry_app/features/about_teacher/ui/teacher_module_screen.dart';
import 'package:starry_app/features/account/ui/widgets/wishlist/wishlist_screen.dart';

final List<RouteBase> studentRouter = [
  StatefulShellRoute.indexedStack(
    pageBuilder: (context, state, navigationShell) {
      return AppTransitions.buildPageWithSlideTransition(
        durationMilliseconds: 400,
        context: context,
        state: state,
        child: MainLayout(
          key: bottomNavKey,
          state: state,
          navigationShell: navigationShell,
        ),
      );
    },
    // builder: (context, state, navigationShell) {
    //   return MainLayout(state: state, navigationShell: navigationShell);
    // },
    branches: [
      // HOME TAB
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: StudentRoutes.home,
            builder: (context, state) =>
                const HomeScreenStudent(key: ValueKey('home')),
            routes: [],
          ),
        ],
      ),

      // Teacher Screen / Starry partners
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: StudentRoutes.teachers,
            builder: (context, state) =>
                const TeacherModuleScreen(key: ValueKey('teacher/partners')),
          ),
        ],
      ),

      // CLASSES TAB
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: StudentRoutes.myClass,
            builder: (context, state) =>
                const MyClass(key: ValueKey('my-classes')),
          ),
        ],
      ),

      // wishlist TAB
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: StudentRoutes.wishlist,
            builder: (context, state) =>
                const WishlistScreen(key: ValueKey('wishlist')),
          ),
        ],
      ),

      // PROFILE TAB
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: StudentRoutes.profile,
            builder: (context, state) =>
                const AccountScreenStudent(key: ValueKey('profile')),
          ),
        ],
      ),
    ],
  ),

  // all courses screen
  GoRoute(
    path: StudentRoutes.allCourses,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const AllCoursesScreen(),
        durationMilliseconds: 300,
      );
    },
  ),

  //notification
  GoRoute(
    path: StudentRoutes.notification,
    pageBuilder: (context, state) {
      final userId = state.pathParameters['userId'];

      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: NotificationScreen(userId: userId!),
        durationMilliseconds: 300,
      );
    },
  ),

  // teacher profile details
  GoRoute(
    path: StudentRoutes.teacherProfile,
    pageBuilder: (context, state) {
      final id = state.pathParameters['id'];

      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: TeacherProfile(teacherId: id),
        durationMilliseconds: 300,
      );
    },
  ),

  // Course details
  GoRoute(
    path: StudentRoutes.courseDetail,
    pageBuilder: (context, state) {
      final courseId = state.pathParameters['courseId'];

      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: CourseDetailsScreen(courseId: courseId!),
        durationMilliseconds: 300,
      );
    },
  ),

  // my class list
  GoRoute(
    path: StudentRoutes.classList,
    pageBuilder: (context, state) {
      final date = state.pathParameters['date']!;

      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: MyClassList(date: date),
        durationMilliseconds: 300,
      );
    },
    routes: [
      // my class details
      GoRoute(
        path: StudentRoutes.myClassDetailsRelative,
        pageBuilder: (context, state) {
          final date = state.pathParameters['date']!;
          final classId = state.pathParameters['classId']!;

          return AppTransitions.buildPageWithSlideTransition(
            context: context,
            state: state,
            child: MyClassDetails(classId: classId, date: date,),
            durationMilliseconds: 300,
          );
        },
      ),
    ],
  ),

  //teacher profile details
  GoRoute(
    path: StudentRoutes.teacherProfileDetails,
    pageBuilder: (context, state) {
      final teacherId = state.pathParameters['teacherId'];

      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: TeacherDetailsScreen(teacherId: teacherId!),
        durationMilliseconds: 300,
      );
    },
  ),

  //dashboard
  GoRoute(
    path: StudentRoutes.dashboad,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const DashboardScreen(),
        durationMilliseconds: 300,
      );
    },
  ),

  //enrolled courses
  GoRoute(
    path: StudentRoutes.enrolledCourses,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const EnrolledCourses(),
        durationMilliseconds: 300,
      );
    },
  ),

  //add points screen
  GoRoute(
    path: StudentRoutes.addPointsStudent,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const AddPointsScreen(),
        durationMilliseconds: 300,
      );
    },
  ),

  //transaction history screen
  GoRoute(
    path: StudentRoutes.transactionHistory,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: TransactionHistoryScreen(state: state),
        durationMilliseconds: 300,
      );
    },
  ),

  //transaction details screen
  GoRoute(
    path: StudentRoutes.transactionDetails,
    pageBuilder: (context, state) {
      final transactionId = state.pathParameters['transactionId'];
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: TransactionDetailsScreen(transactionDetails: transactionId),
        durationMilliseconds: 300,
      );
    },
  ),

  //message Screen
  GoRoute(
    path: StudentRoutes.message,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: MessageScreen(state: state),
        durationMilliseconds: 300,
      );
    },
  ),

  //saved files Screen
  GoRoute(
    path: StudentRoutes.savedFiles,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: SavedFilesScreen(state: state),
        durationMilliseconds: 300,
      );
    },
  ),

  // GoRoute(
  //   path: StudentRoutes.teacherDetails,
  //   pageBuilder: (context, state) {
  //     return AppTransitions.buildPageWithSlideTransition(
  //       context: context,
  //       state: state,
  //       child: StudentTeacherDetailsScreen(),
  //       durationMilliseconds: 300,
  //     );
  //   },
  // ),

  // GoRoute(
  //   path: StudentRoutes.course,
  //   pageBuilder: (context, state) {
  //     return AppTransitions.buildPageWithSlideTransition(
  //       context: context,
  //       state: state,
  //       child: StudentCourses(),
  //       durationMilliseconds: 300,
  //     );
  //   },
  // ),

  GoRoute(
    path: StudentRoutes.meetConference,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const JitsiMeetConference(),
        durationMilliseconds: 300,
      );
    },
  ),

  GoRoute(
    path: StudentRoutes.studentSettings,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        durationMilliseconds: 300,
        context: context,
        state: state,
        child: const SettingsScreen(),
      );
    },
    routes: [
      GoRoute(
        path: StudentRoutes.editPersonalDetailsRelative,
        pageBuilder: (context, state) {
          return AppTransitions.buildPageWithSlideTransition(
            durationMilliseconds: 300,
            context: context,
            state: state,
            child: const EditPersonalDetailsScreen(),
          );
        },
      ),
    ],
  ),

  //help and support screen
  GoRoute(
    path: StudentRoutes.helpAndSupport,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        durationMilliseconds: 300,
        context: context,
        state: state,
        child: const HelpAndSupportScreen(),
      );
    },
    routes: [
      GoRoute(
        path: StudentRoutes.supportTicketRelative,
        pageBuilder: (context, state) {
          return AppTransitions.buildPageWithSlideTransition(
            durationMilliseconds: 300,
            context: context,
            state: state,
            child: const SupportTicketScreen(),
          );
        },
      ),
      GoRoute(
        path: StudentRoutes.getHelpRelative,
        pageBuilder: (context, state) {
          return AppTransitions.buildPageWithSlideTransition(
            durationMilliseconds: 300,
            context: context,
            state: state,
            child: const GetHelpScreen(),
          );
        },
      ),
    ],
  ),
];
