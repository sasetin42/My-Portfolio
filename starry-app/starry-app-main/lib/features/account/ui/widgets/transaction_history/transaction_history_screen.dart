import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/app/ui/student/shell/drawer.dart';
import 'package:starry_app/core/utils/text.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key, required this.state});

  final GoRouterState state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF262448),
      drawer: MainDrawerStudent(currentRoute: state.matchedLocation),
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
                      AssetsImage.patternTransaction,
                      fit: BoxFit.cover,
                    ),
                  ),
        
                  Column(
                    children: [
                      AppBar(
                        // systemOverlayStyle: SystemUiOverlayStyle(
                        //   statusBarColor: Colors.black,
                        // ),
                        title: const TitleTextUtil(
                          text: 'Transaction History',
                          isOnInverseSurface: true,
                        ),
                        centerTitle: true,
                        backgroundColor: Colors.transparent,
                        leading: Builder(
                          builder: (context) {
                            return IconButton(
                              onPressed: () => Scaffold.of(context).openDrawer(),
                              icon: const Icon(Icons.menu_rounded, color: Colors.white),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 0.0, height: 30),
                      const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 32,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LabelTextUtil(
                              text: 'Balance',
                              isOnInverseSurface: true,
                            ),
                            SizedBox(height: 6),
                            Row(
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
                          ],
                        ),
                      ),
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
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(
                        
                        horizontal: 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 32),
                          HeadingTextUtil(
                            text: 'Transaction History',
                            size: HeadingSize.small,
                            fontWeight: FontWeight.bold,
                          ),
                          SizedBox(height: 10),
                        ],
                      ),
                    ),
                    // Transaction list inside the container
                    Expanded(
                      child: ListView.builder(
                        itemCount: 10,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return buildTransactionItem(context);
                        },
                      ),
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

  Widget buildTransactionItem(BuildContext context) {
    return Material(
      child: InkWell(
        onTap: () {
          context.push(StudentRoutes.transactionDetailsRoutesHelper("3"));
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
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
                        color: const Color.fromARGB(153, 136, 136, 136),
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
      ),
    );
  }
}
