// import 'package:flutter/material.dart';
// import 'package:starry_app/core/components/buttons/buttons.dart';
// import 'package:starry_app/core/components/card_util.dart';
// import 'package:starry_app/features/student/teacher/widgets/student_teacher_schedule.dart';
// import 'package:starry_app/core/utils/text.dart';

// class StudentTeacherDetailsScreen extends StatelessWidget {
//   const StudentTeacherDetailsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Placeholder(fallbackHeight: 200),
//             Row(
//               children: [
//                 Expanded(
//                   child: CardUtil(
//                     borderRadius: 0,
//                     paddingHorizontal: 16,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         TitleTextUtil(
//                           text: 'John Dowww',
//                           isOnInverseSurface: true,
//                         ),
//                         TitleTextUtil(
//                           text: 'jaanraaay.causaren@gmail.com',
//                           isOnInverseSurface: true,
//                           size: TitleSize.small,
//                           textColor: const Color.fromARGB(120, 255, 255, 255),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 16),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   TitleTextUtil(text: 'Courses'),
//                   const SizedBox(height: 16),
//                   _generateTeacherCourse(context),
//                   const SizedBox(height: 16),
//                   _generateTeacherCourse(context),
//                   const SizedBox(height: 16),
//                   _generateTeacherCourse(context),
//                   const SizedBox(height: 16),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Row _generateTeacherCourse(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: CardUtil(
//             onTap: () {
//               Navigator.of(context).push(
//                 MaterialPageRoute(
//                   builder: (context) => StudentTeacherSchedule(),
//                 ),
//               );
//             },
//             isButton: true,
//             child: Column(
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: TitleTextUtil(
//                         text: 'Intermediate English ',
//                         textColor: Theme.of(
//                           context,
//                         ).colorScheme.onInverseSurface,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: TitleTextUtil(
//                         text: 'Creative Writing: Short Stories',
//                         size: TitleSize.medium,
//                         textColor: Theme.of(
//                           context,
//                         ).colorScheme.onInverseSurface,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Container(
//                         height: 1,
//                         color: const Color.fromARGB(127, 255, 255, 255),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: BodyTextUtil(
//                         text:
//                             'This course helps students improve their reading, writing, speaking, and listening skills in English. It focuses on grammar, vocabulary, and effective communication for everyday and academic use.',
//                         size: BodySize.medium,
//                         fontWeight: FontWeight.w400,
//                         textColor: Theme.of(
//                           context,
//                         ).colorScheme.onInverseSurface,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 32),

//                 Row(
//                   children: [
//                     Expanded(
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Icon(
//                                     Icons.star_rounded,
//                                     color: Colors.amber,
//                                     size: 16,
//                                   ),
//                                   LabelTextUtil(
//                                     text: '4.5',
//                                     customFontSize: 16,
//                                     textColor: Colors.white,
//                                     fontWeight: FontWeight.w700,
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 8),
//                               Row(
//                                 children: [
//                                   Icon(
//                                     Icons.currency_bitcoin,
//                                     color: Colors.white,
//                                   ),
//                                   LabelTextUtil(
//                                     text: '20.00',
//                                     customFontSize: 18,
//                                     textColor: Colors.white,
//                                     fontWeight: FontWeight.w700,
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),

//                     Expanded(
//                       child: BtnPrimaryUtil(
//                         rowAlignment: MainAxisAlignment.spaceBetween,
//                         customContent: [
//                           Spacer(),
//                           LabelTextUtil(text: 'Enroll'),
//                           Spacer(),
//                           Icon(Icons.arrow_forward_ios_rounded, size: 14),
//                         ],
//                         onTap: () {},
//                         paddingVertical: 10,
//                         colorTxt: Theme.of(context).colorScheme.secondary,
//                         colorBtn: Theme.of(
//                           context,
//                         ).colorScheme.onInverseSurface,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
