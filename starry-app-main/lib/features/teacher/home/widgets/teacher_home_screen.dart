// import 'package:flutter/material.dart';
// import 'package:logging/logging.dart';
// // import 'package:skeletonizer/skeletonizer.dart';
// import 'package:starry_app/core/themes/colors.dart';
// import 'package:starry_app/core/components/app_bar_util.dart';
// import 'package:starry_app/core/components/card_util.dart';
// import 'package:starry_app/core/components/circle_profile_avatar.dart';
// import 'package:starry_app/features/student/main/view_models/user_viewmodel.dart';
// import 'package:starry_app/core/utils/text.dart';

// class TeacherHomeScreen extends StatefulWidget {
//   const TeacherHomeScreen({super.key, required this.viewmodel});

//   final UserViewmodel viewmodel;

//   @override
//   State<TeacherHomeScreen> createState() => TeacherHomeScreenState();
// }

// class TeacherHomeScreenState extends State<TeacherHomeScreen> {
//   final _log = Logger('TeacherHomeScreen');
//   final ScrollController _scrollController = ScrollController();
//   String feed = "Initial feed";

//   void reload() {
//     setState(() {
//       feed = "Reloaded at ${DateTime.now()}";
//       _log.info('Reloading');
//       widget.viewmodel.loadUserData.execute();
//       _log.info('Reloaded');
//     });
//     _scrollController.jumpTo(0);
//   }

//   @override
//   void initState() {
//     widget.viewmodel.loadUserData.addListener(_onLoadingData);
//     widget.viewmodel.loadUserData.execute();
//     super.initState();
//   }

//   @override
//   void didUpdateWidget(TeacherHomeScreen oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     oldWidget.viewmodel.loadUserData.removeListener(_onLoadingData);
//     widget.viewmodel.loadUserData.addListener(_onLoadingData);
//   }

//   @override
//   void dispose() {
//     widget.viewmodel.loadUserData.removeListener(_onLoadingData);
//     super.dispose();
//   }

//   void _onLoadingData() {
//     final operation = widget.viewmodel.loadUserData;
//     if (operation.completed) {
//       operation.clearResult();
//     }
//     if (operation.hasError) {
//       operation.clearResult();
//       operation.clearError();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final viewmodel = widget.viewmodel;
//     return Scaffold(
//       backgroundColor: Theme.of(context).colorScheme.surface,
//       appBar: appBarSection(context, viewmodel),
//       body: Column(
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: CardUtil(
//                   borderRadius: 0,
//                   color: AppColors.violet,
//                   child: Column(
//                     children: [
//                       CircleProfileAvatar(radius: 50,),
//                       const SizedBox(height: 16),
//                       HeadingTextUtil(
//                         text: 'Janray Causaren',
//                         fontWeight: FontWeight.w700,
//                         size: HeadingSize.medium,
//                         isOnInverseSurface: true,
//                       ),
//                       const SizedBox(height: 6),
//                       BodyTextUtil(
//                         text: 'All set! Head to your classroom dashboard.',
//                         isOnInverseSurface: true,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           Center(),
//         ],
//       ),
//     );
//   }

//   AppBarUtil appBarSection(BuildContext context, UserViewmodel viewmodel) {
//     return AppBarUtil(
//       onTap: () {},
//       leading: IconButton(
//         color: AppColors.white,
//         onPressed: () {
//           Scaffold.of(context).openDrawer();
//         },
//         icon: Icon(Icons.menu_rounded),
//       ),
//       // heightAppBar: 64 * 2,
//       titleSpacing: 0,
//       backgroundColor: AppColors.violet,
//       actionPaddingH: 10,
//       actionPaddingV: 10,
//       actions: [
//         IconButton(
//           icon: const Icon(
//             Icons.notifications,
//             color: AppColors.white,
//             size: 24,
//           ),
//           onPressed: () {},
//         ),
//       ],
//     );
//   }

// }
