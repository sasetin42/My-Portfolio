import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/features/help_support/faq_item.dart';
import 'package:starry_app/features/help_support/util_text_field.dart';
import 'package:starry_app/core/components/buttons/component_button_scale.dart';
import 'package:starry_app/app/ui/student/shell/drawer.dart';
import 'package:starry_app/core/utils/text.dart';

class HelpAndSupportScreen extends StatelessWidget {
  const HelpAndSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MainDrawerStudent(currentRoute: StudentRoutes.helpAndSupport),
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
                         leading: Builder(
                          builder: (context) {
                            return IconButton(
                              onPressed: () => Scaffold.of(context).openDrawer(),
                              icon: const Icon(Icons.menu_rounded, color: Colors.white),
                            );
                          },
                        ),
                        backgroundColor: Colors.transparent,
                        centerTitle: true,
                        title: const TitleTextUtil(
                          text: 'Help/Support',
                          isOnInverseSurface: true,
                          size: TitleSize.medium,
                        ),
                      ),
                      const SizedBox(width: 0.0, height: 30),
                      // HeadingTextUtil(
                      //   text: 'Help Center',
                      //   isOnInverseSurface: true,
                      // ),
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

                      // Padding(
                      //   padding: const EdgeInsets.symmetric(horizontal: 16),
                      //   child: buildTextBuild(),
                      // ),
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
                    // SizedBox(height: 30),
                    // Row(
                    //   children: [
                    //     Expanded(
                    //       child: buildButton(
                    //         onTap: () {
                    //           pushRelativeScreen(
                    //             context: context,
                    //             route: StudentRoutes.supportTicket,
                    //           );
                    //         },
                    //       ),
                    //     ),
                    //     SizedBox(width: 16),
                    //     Expanded(
                    //       child: buildButton(
                    //         onTap: () {
                    //           pushRelativeScreen(
                    //             context: context,
                    //             route: StudentRoutes.getHelp,
                    //           );
                    //         },
                    //         color: Color(0xFFFFDA89),
                    //         title: 'Get Help',
                    //         description:
                    //             "Get answers to commonly asked questions",
                    //       ),
                    //     ),
                    //   ],
                    // ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextField buildTextBuild() {
    return TextField(
      decoration: InputDecoration(
        // isDense: true,
        prefixIcon: const Padding(
          padding: EdgeInsets.only(left: 20.0, right: 8),
          child: Icon(Icons.search_rounded),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        fillColor: Colors.white,
        filled: true,

        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  Widget buildButton({
    String? description,
    String? title,
    Color? color,
    required VoidCallback onTap,
  }) {
    return ComponentButtonScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: BoxBorder.all(color: color ?? Colors.green, width: 2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: (color ?? Colors.green).withAlpha(30),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(Icons.wb_iridescent, color: color ?? Colors.green),
              ),
            ),
            const SizedBox(height: 10),
            BodyTextUtil(
              text: description ?? 'Track the status of your support tickets',
              size: BodySize.small,
              textColor: Colors.grey.shade600,
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TitleTextUtil(
                  text: title ?? 'Support \nTicket',
                  size: TitleSize.medium,
                  fontWeight: FontWeight.w600,
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: color ?? Colors.green,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void pushRelativeScreen({
    required BuildContext context,
    required String route,
  }) {
    context.push(route);
  }

  void goRootScreen({required BuildContext context, required String route}) {
    context.go(route);
  }
}
