import 'package:flutter/material.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/features/help_support/faq_item.dart';
import 'package:starry_app/features/help_support/util_text_field.dart';
import 'package:starry_app/core/utils/text.dart';

class GetHelpScreen extends StatelessWidget {
  const GetHelpScreen({super.key});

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
                          text: 'Get Help',
                          isOnInverseSurface: true,
                          size: TitleSize.medium,
                        ),
                      ),
                      const SizedBox(width: 0.0, height: 30),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 50),
                        child: Row(
                          children: [
                            Expanded(
                              child: HeadingTextUtil(
                                textAlignment: TextAlign.center,
                                text: 'Want to ask something from us?',
                                isOnInverseSurface: true,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 0.0, height: 30),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: UtilTextField(hintText: 'Search Question'),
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
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(46),
                    topRight: Radius.circular(46),
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 30),
                    HeadingTextUtil(
                      text: 'Frequently Asked Questions',
                      size: HeadingSize.small,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: 10),
                    FaqItem(
                      question: 'How to enroll to class?',
                      answer:
                          ' Lorem, ipsum dolor sit amet consectetur adipisicing elit. Dolores expedita id ab esse, et magnam quo aliquid neque voluptas error?',
                    ),
                    FaqItem(
                      question: 'Question 2?',
                      answer:
                          ' Lorem, ipsum dolor sit amet consectetur adipisicing elit. Dolores expedita id ab esse, et magnam quo aliquid neque voluptas error?',
                    ),
                    FaqItem(
                      question: 'Question 3?',
                      answer:
                          ' Lorem, ipsum dolor sit amet consectetur adipisicing elit. Dolores expedita id ab esse, et magnam quo aliquid neque voluptas error?',
                    ),
                    FaqItem(
                      question: 'Question 4?',
                      answer:
                          ' Lorem, ipsum dolor sit amet consectetur adipisicing elit. Dolores expedita id ab esse, et magnam quo aliquid neque voluptas error?',
                    ),
                    FaqItem(
                      question: 'Question 5?',
                      answer:
                          ' Lorem, ipsum dolor sit amet consectetur adipisicing elit. Dolores expedita id ab esse, et magnam quo aliquid neque voluptas error?',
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
}
