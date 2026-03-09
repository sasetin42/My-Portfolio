import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/themes/colors.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';

class AddNewCourseScreen extends StatelessWidget {
  const AddNewCourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = CourseLevel.values.map((e) => e.name.toUpperCase(),);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        title: const TitleTextUtil(
          text: "Add New Course",
          size: TitleSize.medium,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: Dimension.of(context).paddingScreenHorizontal,
        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            const SizedBox(height: 30),
            const TitleTextUtil(
              text: 'Course Title',
              textColor: Colors.grey,
              size: TitleSize.small,
              fontWeight: FontWeight(500),
            ),
            const SizedBox(height: 10),
            TextField(
              style: const TextStyle(fontSize: 14, color: AppColors.black),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: Colors.grey.shade200,
                    width: 1.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: const BorderSide(
                    color: AppColors
                        .black, // Usually good to change color on focus
                    width: 1,
                  ),
                ),
                border: const OutlineInputBorder(),
                // labelText: 'Add New Title',
                hintText: 'Add New Title',
                hintStyle: TextStyle(fontSize: 14, color: Colors.grey.shade400),
              ),
            ),
            const SizedBox(height: 30),
            const TitleTextUtil(
              text: 'Level',
              textColor: Colors.grey,
              size: TitleSize.small,
              fontWeight: FontWeight(500),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField2<String>(
              isExpanded: true,

              decoration: InputDecoration(
                // Add Horizontal padding using menuItemStyleData.padding so it matches
                // the menu padding when button's width is not specified.
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: Colors.grey.shade300,
                    width: 1.0,
                  ),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: AppColors.black,
                    width: 1,
                  ), // Change color/width here
                ),
                // Add more decoration..
              ),
              hint: const Text('Level', style: TextStyle(fontSize: 14)),
              items: items
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,

                      child: BodyTextUtil(text: e),
                    ),
                  )
                  .toList(),
              validator: (value) {
                if (value == null) {
                  return 'Please select gender.';
                }
                return null;
              },
              onChanged: (value) {
                //Do something when selected item is changed.
              },
              onSaved: (value) {},
              buttonStyleData: const ButtonStyleData(
                padding: EdgeInsets.only(right: 8),
              ),

              iconStyleData: const IconStyleData(
                icon: Icon(Icons.arrow_drop_down, color: Colors.black45),
                iconSize: 24,
              ),
              dropdownStyleData: DropdownStyleData(
                offset: const Offset(0, -6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              menuItemStyleData: const MenuItemStyleData(
                padding: EdgeInsets.symmetric(horizontal: 16),
              ),
            ),

            const SizedBox(height: 30),
            const TitleTextUtil(
              text: 'Description',
              textColor: Colors.grey,
              size: TitleSize.small,
              fontWeight: FontWeight(500),
            ),
            const SizedBox(height: 10),
            TextFormField(
              // 1. Allow for multiple lines
              maxLines: 8, // The box starts at this height (or can grow to it)
              minLines: 4, // The minimum height of the field
              keyboardType: TextInputType
                  .multiline, // Shows the "Enter" key on the keyboard
              // 2. Your requested styling
              style: const TextStyle(fontSize: 14, color: AppColors.black),

              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintStyle: TextStyle(fontSize: 14, color: Colors.grey.shade400),
                hintText: 'Enter a description...',
                alignLabelWithHint:
                    true, // Keeps the label at the top-left for multi-line

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: Colors.grey.shade200,
                    width: 1.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: const BorderSide(
                    color: AppColors.black,
                    width: 1,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            const TitleTextUtil(
              text: 'Course Header',
              textColor: Colors.grey,
              size: TitleSize.small,
              fontWeight: FontWeight(500),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
            ),

            const SizedBox(height: 10),
            ComponentButtonScale(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 177, 211, 240),
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                child: const Row(
                  mainAxisAlignment: .center,
                  children: [
                    Icon(Icons.file_upload_outlined),
                    SizedBox(width: 6),
                    LabelTextUtil(text: "Upload an image"),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            const TitleTextUtil(
              text: 'Price Points',
              textColor: Colors.grey,
              size: TitleSize.small,
              fontWeight: FontWeight(500),
            ),
            const SizedBox(height: 10),
             TextField(
              style: const TextStyle(fontSize: 14, color: AppColors.black),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: Colors.grey.shade200,
                    width: 1.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: const BorderSide(
                    color: AppColors
                        .black, // Usually good to change color on focus
                    width: 1,
                  ),
                ),
                border: const OutlineInputBorder(),
                // labelText: 'Add New Title',
                hintText: 'Add Price Points',
                hintStyle: TextStyle(fontSize: 14, color: Colors.grey.shade400),
              ),
            ),
            const SizedBox(height: 30),
            ComponentButtonScale(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.navyBlue,
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                child: const Row(
                  mainAxisAlignment: .center,
                  children: [
                    HeadingTextUtil(
                      text: "Create Course",
                      isOnInverseSurface: true,
                      size: HeadingSize.small,
                      fontWeight: .w700,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
