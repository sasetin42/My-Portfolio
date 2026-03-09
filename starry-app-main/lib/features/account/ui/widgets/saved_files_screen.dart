import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/app/ui/student/shell/drawer.dart';
import 'package:starry_app/core/utils/text.dart';

class SavedFilesScreen extends StatelessWidget {
  const SavedFilesScreen({super.key, required this.state});

  final GoRouterState state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MainDrawerStudent(currentRoute: state.matchedLocation),
      appBar: AppBar(title: const Text('')),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: buildContent(),
            ),
          ),
        ],
      ),
    );
  }

  Column buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BodyTextUtil(text: 'Hello, Student', textColor: Colors.grey.shade600,),
        const HeadingTextUtil(
          text: 'Manage your saved files',
          fontWeight: FontWeight.bold,
        ),
        const SizedBox(height: 32),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search file...',
                    border: InputBorder.none,
                    isDense: true,
                    prefixIcon: Icon(Icons.search_rounded),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        Row(
          children: [
            Expanded(
              child: docsButton(
                color: const Color(0xFF48B405),
                iconColor: Colors.white,
                iconSize: 32,
                label: 'Documents',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: docsButton(
                color: const Color(0xFF7470E4),
                iconColor: Colors.white,
                iconSize: 32,
                label: 'Images',
                icon: Icons.image,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: docsButton(
                color: const Color(0xFFCB70E4),
                iconColor: Colors.white,
                iconSize: 32,
                label: 'Videos',
                icon: Icons.video_collection_rounded,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: docsButton(
                color: const Color(0xFFE4A270),
                iconColor: Colors.white,
                iconSize: 32,
                label: 'Audios',
                icon: Icons.audio_file,
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        const HeadingTextUtil(
          text: 'Recent saved files',
          fontWeight: FontWeight.bold,
          size: HeadingSize.small,
        ),
        const SizedBox(height: 20),
        buildFileItem(),
        buildFileItem(),
        buildFileItem(),
        buildFileItem(),
      ],
    );
  }

  ComponentButtonScale buildFileItem() {
    return ComponentButtonScale(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12.0),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              width: 0.5,
              color: const Color.fromARGB(255, 207, 207, 207),
            ),
          ),
          child: const Row(
            children: [
              CircleAvatar(radius: 20, child: Icon(Icons.image)),
              SizedBox(width: 16, height: 0.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleTextUtil(text: 'Assignment.jpg'),
                  BodyTextUtil(
                    text: '9,32 KB - December 5,2025',
                    size: BodySize.small,
                    textColor: Colors.grey,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  ComponentButtonScale docsButton({
    required Color color,
    required String label,
    IconData? icon,
    required Color iconColor,
    required double iconSize,
  }) {
    return ComponentButtonScale(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 32),
          child: Column(
            children: [
              Icon(
                icon ?? Icons.insert_drive_file_sharp,
                color: Colors.white,
                size: iconSize,
              ),
              const SizedBox(width: 0.0, height: 20),
              LabelTextUtil(text: label, isOnInverseSurface: true),
            ],
          ),
        ),
      ),
    );
  }
}
