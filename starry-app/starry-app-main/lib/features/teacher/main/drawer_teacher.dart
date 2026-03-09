// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:provider/provider.dart';
// import 'package:skeletonizer/skeletonizer.dart';
// import 'package:starry_app/app/routing/routes.dart';
// import 'package:starry_app/features/student/main/view_models/user_viewmodel.dart';
// import 'package:starry_app/core/utils/text.dart';

// class MainDrawerTeacher extends StatelessWidget {
//   const MainDrawerTeacher({super.key, required this.currentRoute});

//   final String currentRoute;

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       // backgroundColor: Color(0xFF262448),
//       backgroundColor: const Color(0xFFF5F5F5),
//       child: SafeArea(
//         child: ListTileTheme(
//           horizontalTitleGap: 6,
//           dense: true, // makes all tiles more compact
//           child: CustomScrollView(
//             slivers: [
//               SliverToBoxAdapter(
//                 child: Material(
//                   color: const Color(0xFFF5F5F5),
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: Container(
//                           color: const Color(0xFFFFFFFF),
//                           padding: const EdgeInsets.only(
//                             left: 40,
//                             right: 40,
//                             top: 40,
//                             bottom: 60,
//                           ),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               Stack(
//                                 alignment: Alignment.bottomRight,
//                                 children: [
//                                   Padding(
//                                     padding: const EdgeInsets.only(
//                                       right: 12.0,
//                                       bottom: 2,
//                                     ),
//                                     child: Consumer<UserViewmodel>(
//                                       builder: (context, viewmodel, child) {
//                                         final user = viewmodel.user;
//                                         return Container(
//                                           decoration: BoxDecoration(
//                                             border: BoxBorder.all(
//                                               color: const Color(0xFF4F4E86),
//                                               width: 2,
//                                             ),
//                                             borderRadius: BorderRadius.circular(
//                                               100,
//                                             ),
//                                           ),
//                                           child: Padding(
//                                             padding: const EdgeInsets.all(4.0),
//                                             child: ClipRRect(
//                                               borderRadius:
//                                                   BorderRadiusGeometry.circular(
//                                                     100,
//                                                   ),
//                                               child: SizedBox(
//                                                 width: 100,
//                                                 height: 100,
//                                                 child:
//                                                     user != null &&
//                                                         user.avatarBase64 !=
//                                                             null
//                                                     ? Image.memory(
//                                                         viewmodel
//                                                             .getSafeAvatarBase64!,
//                                                         fit: BoxFit.cover,
//                                                       )
//                                                     : Container(
//                                                         width: 100,
//                                                         height: 100,
//                                                         decoration: const BoxDecoration(
//                                                           color: Color.fromARGB(
//                                                             255,
//                                                             197,
//                                                             197,
//                                                             197,
//                                                           ), // skeleton base color
//                                                           shape:
//                                                               BoxShape.circle,
//                                                         ),
//                                                       ),
//                                               ),
//                                             ),
//                                           ),
//                                         );
//                                       },
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 6),
//                               Consumer<UserViewmodel>(
//                                 builder: (context, viewmodel, child) {
//                                   final profile = viewmodel.userProfile;
//                                   final user = viewmodel.user;
//                                   return Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.center,
//                                     children: [
//                                       Skeletonizer(
//                                         enabled: profile == null ? true : false,
//                                         child: HeadingTextUtil(
//                                           text: profile != null
//                                               ? '${viewmodel.getSafeUserProfile.firstName} ${viewmodel.getSafeUserProfile.lastName}'
//                                               : 'No Username',
//                                           customFontSize: 20,
//                                           // textColor: Theme.of(
//                                           //   context,
//                                           // ).colorScheme.surface,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 4),
//                                       Skeletonizer(
//                                         enabled: user == null ? true : false,
//                                         child: LabelTextUtil(
//                                           text: user != null
//                                               ? viewmodel.getSafeEmail
//                                               : 'no user email',
//                                           fontWeight: FontWeight.w600,
//                                           size: LabelSize.small,
//                                           // textColor: const Color(
//                                           //   0xFF4F4E86,
//                                           // ),
//                                         ),
//                                       ),
//                                     ],
//                                   );
//                                 },
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               SliverFillRemaining(
//                 hasScrollBody: false,
//                 child: Material(
//                   color: const Color(0xFF262448),
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                     child: Column(
//                       children: [
//                         const SizedBox(height: 32),
//                         _buildTile(
//                           onTap: () {
//                             context.go(TeacherRoutes.home);
//                           },
//                           title: "Home",
//                           routeName: TeacherRoutes.home,
//                           currentRoute: currentRoute,
//                           icon: Icons.home_outlined,
//                         ),
//                         _buildTile(
//                           onTap: () {},
//                           title: "Subjects & Courses",
//                           routeName: "/",
//                           currentRoute: currentRoute,
//                           icon: Icons.history_rounded,
//                         ),
//                         _buildTile(
//                           onTap: () {
//                             context.go(TeacherRoutes.students);
//                           },
//                           title: "Students",
//                           routeName: TeacherRoutes.students,
//                           currentRoute: currentRoute,
//                           icon: Icons.inbox_outlined,
//                         ),
//                         _buildTile(
//                           onTap: () {},
//                           title: "Tasks & Quizzes",
//                           routeName: "/",
//                           currentRoute: currentRoute,
//                           icon: Icons.save_outlined,
//                         ),
//                         _buildTile(
//                           onTap: () {},
//                           title: "Lessons & Modules",
//                           routeName: "/",
//                           currentRoute: currentRoute,
//                           icon: Icons.message_outlined,
//                         ),
//                         _buildTile(
//                           onTap: () {
//                             context.go(TeacherRoutes.feedback);
//                           },
//                           title: "Feedback",
//                           routeName: TeacherRoutes.feedback,
//                           currentRoute: currentRoute,
//                           icon: Icons.message_outlined,
//                         ),
//                         const Spacer(),
//                         _buildTile(
//                           onTap: () {
//                             context.go(TeacherRoutes.settings);
//                           },
//                           title: "Settings",
//                           routeName: TeacherRoutes.settings,
//                           currentRoute: currentRoute,
//                           icon: Icons.settings_outlined,
//                         ),
//                         _buildTile(
//                           onTap: () {},
//                           title: "Help Center",
//                           routeName: "/",
//                           currentRoute: currentRoute,
//                           icon: Icons.message_outlined,
//                         ),

//                         // LogoutButton(
//                         //   isTeacher: true,
//                         //   viewmodel: LogoutViewmodel(
//                         //     userViewmodel: context.read(),
//                         //     authRepository: context.read(),
//                         //   ),
//                         // ),
//                         const Spacer(),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   ListTile _buildTile({
//     required String title,
//     required String routeName,
//     required String currentRoute,
//     Widget? customIcon,
//     IconData? icon,
//     Color? iconColor,
//     required VoidCallback onTap,
//     double? iconSize,
//     double? fontSize,
//     FontWeight? fontWeight,
//     double? paddingLeft,
//     double? paddingTop,
//     double? paddingRight,
//     double? paddingBottom,
//   }) {
//     final bool isSelected = currentRoute == routeName;
//     return ListTile(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
//       leading:
//           customIcon ??
//           Icon(
//             icon ?? Icons.logout_rounded,
//             color: iconColor ?? const Color.fromARGB(221, 255, 255, 255),
//             size: iconSize ?? 22,
//           ),
//       selected: isSelected,
//       selectedTileColor: const Color(0xFF605F76),
//       contentPadding: EdgeInsets.only(
//         left: paddingLeft ?? 32,
//         top: paddingTop ?? 0,
//         bottom: paddingBottom ?? 0,
//         right: paddingRight ?? 0,
//       ),
//       title: LabelTextUtil(
//         text: title,
//         isOnInverseSurface: true,
//         customFontSize: fontSize ?? 16,
//         fontWeight: fontWeight ?? FontWeight.w600,
//       ),
//       onTap: onTap,
//     );
//   }
// }
