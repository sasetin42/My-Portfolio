import 'package:flutter/material.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/core/utils/text.dart';

class AddPointsScreen extends StatelessWidget {
  const AddPointsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3575B0),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const TitleTextUtil(text: 'Topup', textColor: Colors.white),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },

          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Stack(
              children: [
                Positioned(
                  right: -10,
                  top: -100,
                  child: Image.asset(AssetsImage.patternTransaction),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 32,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const LabelTextUtil(
                            text: 'Balance',
                            isOnInverseSurface: true,
                          ),
                          const SizedBox(height: 6),
                          const Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              HeadingTextUtil(
                                text: '26,135',
                                fontWeight: FontWeight.bold,
                                isOnInverseSurface: true,
                              ),
                              SizedBox(width: 6),
                              TitleTextUtil(
                                text: 'pts',
                                size: TitleSize.medium,
                                fontWeight: FontWeight.w700,
                                isOnInverseSurface: true,
                              ),
                            ],
                          ),
                          const SizedBox(height: 26),
                          ComponentButtonScale(
                            onTap: () {},
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 16,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Row(
                                children: [
                                  Icon(
                                    Icons.playlist_add_circle,
                                    color: Colors.blue,
                                    size: 28,
                                  ),
                                  SizedBox(width: 10),
                                  LabelTextUtil(text: 'Add points'),
                                  Spacer(),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: Colors.blue,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // 
                  ],
                ),
              ],
            ),
          ),

          SliverFillRemaining(
            hasScrollBody: true,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  /// Section header
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        HeadingTextUtil(
                          text: 'Recent Transaction',
                          size: HeadingSize.small,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),

                  /// Transaction list
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: 3, // replace with your list length
                      itemBuilder: (context, index) {
                        return buildTransactionItem();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTransactionItem() {
    return Material(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              bottom: BorderSide(width: 1, color: Colors.grey.shade100),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(153, 105, 240, 175),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(width: 16, height: 0.0),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TitleTextUtil(
                        text: "Course Payment",
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(height: 6),
                      LabelTextUtil(
                        text: "Monday - 5:00PM",
                        textColor: Colors.grey,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(width: 10, height: 0.0),
              const TitleTextUtil(
                text: '-100 pts',
                textColor: Colors.black,
                size: TitleSize.small,
                fontWeight: FontWeight.bold,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
