import 'package:flutter/material.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/features/help_support/util_text_field.dart';
import 'package:starry_app/core/utils/dimension.dart';
import 'package:starry_app/core/utils/text.dart';

enum TicketFilter { all, active, close }

class SupportTicketScreen extends StatefulWidget {
  const SupportTicketScreen({super.key});

  @override
  State<SupportTicketScreen> createState() => _SupportTicketScreenState();
}

class _SupportTicketScreenState extends State<SupportTicketScreen> {
  TicketFilter selectedFilter = TicketFilter.all;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF262448),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Image.asset(
                      AssetsDecoration.bgAccount,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Column(
                    children: [
                      AppBar(
                        leading: IconButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          icon: const Icon(Icons.arrow_back, color: Colors.white),
                        ),
                        backgroundColor: Colors.transparent,
                        centerTitle: true,
                        title: const TitleTextUtil(
                          text: 'Support Ticket',
                          isOnInverseSurface: true,
                          size: TitleSize.medium,
                        ),
                      ),
                      const SizedBox(width: 0.0, height: 30),
                      const HeadingTextUtil(
                        text: 'My Support Ticket',
                        isOnInverseSurface: true,
                      ),
                      const SizedBox(width: 0.0, height: 30),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: UtilTextField(hintText: 'Search Ticket'),
                      ),

                      const SizedBox(width: 0.0, height: 40),
                    ],
                  ),
                ],
              ),
            ),
            SliverFillRemaining(
              // fillOverscroll: false,
              hasScrollBody: false,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(46),
                    topRight: Radius.circular(46),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 30),
                    Padding(
                      padding: Dimension.of(context).edgeInsetsHorizontal,
                      child: Wrap(
                        spacing: 10,
                        children: TicketFilter.values.map((filter) {
                          final isSelected = selectedFilter == filter;
                          return ChoiceChip(
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 16,
                            ),
                            label: LabelTextUtil(
                              text: filter.name.toProperCase(),
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                              textColor: isSelected ? Colors.white : Colors.grey,
                            ),
                            selected: isSelected,
                            selectedColor: const Color(0xFF94BFFF),
                            backgroundColor: Colors.white,
                            showCheckmark: false,
                      
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                color: isSelected
                                    ? const Color(0xFF94BFFF)
                                    : Colors.grey.shade300,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            onSelected: (value) {
                              setState(() {
                                selectedFilter = filter;
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 16,),
                    buildTicketInfo(
                      onTap: () {},
                      title: 'Lorem Ipsum is simply dummy text of the printing',
                      details: 'Ticket 091421423 • December 3, 2025',
                    ),
                    buildTicketInfo(
                      onTap: () {},
                      title: 'Lorem Ipsum is simply dummy text of the printing',
                      details: 'Ticket 091421423 • December 3, 2025',
                    ),
                    buildTicketInfo(
                      onTap: () {},
                      title: 'Lorem Ipsum is simply dummy text of the printing',
                      details: 'Ticket 091421423 • December 3, 2025',
                    ),
                    buildTicketInfo(
                      onTap: () {},
                      title: 'Lorem Ipsum is simply dummy text of the printing',
                      details: 'Ticket 091421423 • December 3, 2025',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTicketInfo({
    String? title,
    String? details,

    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: BoxBorder.fromLTRB(
          bottom: BorderSide(width: 1, color: Colors.grey.shade100),
        ),
      ),
      child: Material(
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: Dimension.paddingHorizontal),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  minRadius: 0,
                  backgroundColor: Colors.blue.withAlpha(30),
                  child: const Padding(
                    padding: EdgeInsets.all(12),
                    child: Icon(Icons.confirmation_num, color: Colors.blue),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LabelTextUtil(
                        text: title ?? 'title',
                        fontWeight: FontWeight.bold,
                        
                       
                      ),
                      const SizedBox(height: 6),
                      BodyTextUtil(
                        text: details ?? 'details',
                        textColor: Colors.grey.shade500,
                        size: BodySize.small,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

extension StringCasingExtension on String {
  String toProperCase() {
    if (isEmpty) return this;
    return split(' ')
        .map(
          (word) => word.isEmpty
              ? word
              : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}',
        )
        .join(' ');
  }
}
