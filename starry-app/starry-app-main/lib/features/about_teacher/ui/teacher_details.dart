import 'package:flutter/material.dart';
import 'package:starry_app/features/about_teacher/ui/student_teacher_schedule.dart';
import 'package:starry_app/core/utils/text.dart';

class TeacherProfile extends StatelessWidget {
  const TeacherProfile({super.key, this.teacherId});

  final String? teacherId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(      
      appBar: AppBar(title: const Text('Teacher Profile')),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                
                children: [
                  const Placeholder(fallbackHeight: 300, fallbackWidth: double.infinity,),
                  const TitleTextUtil(text: 'Biography', fontWeight: FontWeight.w500),
                  const BodyTextUtil(
                    text:
                        'Lorem Ipsum is simply dummy text of the printing and typesetting industry.Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
                    size: BodySize.medium,
                    textColor: Colors.grey,
                  ),
                  const TitleTextUtil(text: 'Education', fontWeight: FontWeight.w500),
                  const TitleTextUtil(
                    text: 'Schedule of Classes',
                    fontWeight: FontWeight.w500,
                  ),
                  scheduleCard(),
                  scheduleCard(),
                  scheduleCard(),
                  scheduleCard(),
                  const StudentTeacherSchedule(),
                  const SizedBox(width: 0.0, height: 16),
                  const TitleTextUtil(text: 'Courses', fontWeight: FontWeight.w500),
                  const SizedBox(width: 0.0, height: 24),
                  const Placeholder(fallbackHeight: 100,),
                  const SizedBox(width: 0.0, height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Container scheduleCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 206, 241, 255),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              LabelTextUtil(text: 'December 5, 2025'),
              LabelTextUtil(text: '10:00 AM'),
            ],
          ),
        ],
      ),
    );
  }
}
