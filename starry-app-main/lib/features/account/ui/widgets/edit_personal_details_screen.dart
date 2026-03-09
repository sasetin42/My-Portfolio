import 'package:flutter/material.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/components/component_padding.dart';
import 'package:starry_app/core/components/containers/component_container_rounded.dart';
import 'package:starry_app/core/utils/text.dart';

class EditPersonalDetailsScreen extends StatelessWidget {
  const EditPersonalDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            automaticallyImplyLeading: true,
            title: TitleTextUtil(text: 'Edit Profile'),
            centerTitle: true,
          ),
          SliverFillRemaining(
            hasScrollBody: false, // important so it fills remaining height
            child: Column(
              children: [
                buildRowDetails(
                  onEdit: () {},
                  label: 'Full Name',
                  value: 'John Doe',
                ),
                buildRowDetails(
                  onEdit: () {},
                  label: 'Birthdate',
                  value: 'December 10,2004',
                ),
                buildRowDetails(
                  onEdit: () {},
                  label: 'Email',
                  value: 'test@gmail.com',
                ),
                buildRowDetails(onEdit: () {}, label: 'Gender', value: 'Male'),
                buildRowDetails(
                  onEdit: () {},
                  label: 'Country',
                  value: 'Philippines',
                ),
                buildRowDetails(
                  onEdit: () {},
                  label: 'Delete Account',
                  value: '',
                  changeEditLabel: 'Delete',
                ),

                const Spacer(), // 👈 pushes button to bottom

                ComponentPadding(
                  child: ComponentButtonScale(
                    onTap: () {
                      showExitBottomSheet(context);
                    },
                    child: const ComponentContainerRounded(
                      color: Colors.blue,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          LabelTextUtil(
                            text: "Update",
                            isOnInverseSurface: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<bool?> showExitBottomSheet(BuildContext context) {
    return showModalBottomSheet<bool>(
      context: context,
      isDismissible: true,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const TitleTextUtil(text: "Discard changes?"),

              const SizedBox(height: 10),
              const BodyTextUtil(
                textAlignment: .center,
                text: "If you go back now, your changes will not be saved.",
              ),
              const SizedBox(height: 20),
              ComponentButtonScale(
                onTap: () => Navigator.pop(context, false),
                child: const ComponentContainerRounded(
                  color: Colors.blue,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LabelTextUtil(text: "Stay", isOnInverseSurface: true),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ComponentButtonScale(
                onTap: () => Navigator.pop(context, true),

                child: const ComponentContainerRounded(
                  color: Colors.redAccent,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LabelTextUtil(
                        text: "Discard Changes",
                        isOnInverseSurface: true,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildRowDetails({
    String? label,
    String? value,
    String? changeEditLabel,
    required VoidCallback onEdit,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: BoxBorder.fromLTRB(
          bottom: BorderSide(width: 1, color: Colors.grey.shade100),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 24),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LabelTextUtil(
                  text: label ?? '',
                  fontWeight: FontWeight.bold,
                  customFontSize: 16,
                ),
                changeEditLabel != null
                    ? const SizedBox.shrink()
                    : BodyTextUtil(text: value ?? ''),
              ],
            ),
            Material(
              borderRadius: BorderRadius.circular(20),
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: onEdit,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: LabelTextUtil(
                    text: changeEditLabel ?? 'Edit',
                    customFontSize: 16,
                    textColor: Colors.blue,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
