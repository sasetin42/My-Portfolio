import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/components/appbar/app_bar_util.dart';
import 'package:starry_app/core/components/buttons/buttons.dart';
import 'package:starry_app/core/utils/text.dart';

class EnrolledStudentsDetails extends StatelessWidget {
  const EnrolledStudentsDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarUtil(
        titleSpacing: 6,
        title: const TitleTextUtil(
          text: 'Student Profile',
          fontWeight: FontWeight.w700,
        ),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 20,
            color: Colors.black,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize:  MainAxisSize.min,
            children: [
              _heroSection(),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: buildInfoContainer(title: 'Last Name', value: ''),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: buildInfoContainer(title: 'First Name', value: ''),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: buildInfoContainer(title: 'Gender', value: ''),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: buildInfoContainer(title: 'Country', value: ''),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              buildInfoContainer(title: 'Date of Birth', value: ''),
              const SizedBox(height: 16),
              buildInfoContainer(title: 'Email Address', value: ''),
              const SizedBox(height: 16),
              // const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: BtnPrimaryUtil(
                      onTap: () {},
                      borderRadius: 10,
                      sizeFont: 16,
                      txtButton: 'Schedule',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: BtnPrimaryUtil(
                      onTap: () {},
                      borderRadius: 10,
                      sizeFont: 16,
                      txtButton: 'See Progress',
                    ),
                  ),
                ],
              ),
              // const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Container _heroSection() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.violet,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 32.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: BoxBorder.all(color: const Color(0xFF4F4E86), width: 2),

                borderRadius: BorderRadius.circular(100),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.grey[300],
                  child: const Icon(Icons.person, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TitleTextUtil(
                      text: 'Janray causaren',
                      fontWeight: FontWeight.w700,
                      customFontSize: 20,
                      isOnInverseSurface: true,
                    ),
                  ],
                ),
                SizedBox(height: 6),
                BodyTextUtil(
                  text: 'No email',
                  fontWeight: FontWeight.w600,
                  size: BodySize.small,
                  textColor: Color.fromARGB(255, 79, 78, 134),
                  isOnInverseSurface: true,
                ),
                SizedBox(height: 12),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Container buildInfoContainer({required String title, required String value}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 242, 242, 255),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LabelTextUtil(
              text: title,
              size: LabelSize.medium,
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                BodyTextUtil(text: value, fontWeight: FontWeight.w600),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
