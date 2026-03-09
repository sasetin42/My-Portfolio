import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/config/constant/assets.dart';
import 'package:starry_app/core/utils/text.dart';

class TransactionDetailsScreen extends StatelessWidget {
  const TransactionDetailsScreen({super.key, this.transactionDetails});

  final String? transactionDetails;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF262448), 
      body: SafeArea(
        child: Stack(
          children: [
            // Background pattern
            Positioned(
              top: 0,
              right: 0,
              child: Image.asset(
                AssetsImage.patternTransaction,
                fit: BoxFit.cover,
              ),
            ),

            Positioned(
              bottom: 0,
              left: 0,
              child: Transform.rotate(
                angle: 3.14159,
                child: Image.asset(
                  AssetsImage.patternTransaction,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Main content
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  title: const TitleTextUtil(
                    text: 'Transaction Details',
                    isOnInverseSurface: true,
                  ),
                  centerTitle: true,
                  backgroundColor: Colors.transparent,
                  leading: IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                  ),
                ),

                // Scrollable content
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          const SizedBox(height: 40),

                          // Main Card
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withAlpha(10),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                // Success Icon
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    color: Colors.blue.shade100,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Icon(
                                        Icons.circle,
                                        size: 60,
                                        color: Colors.blue.shade300,
                                      ),
                                      const Icon(
                                        Icons.check,
                                        size: 40,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 20),

                                const TitleTextUtil(
                                  text: 'Course Payment',
                                  size: TitleSize.large,
                                  fontWeight: FontWeight.bold,
                                ),

                                const SizedBox(height: 8),

                                LabelTextUtil(
                                  text: 'December 08, 2024, 02:50:52 pm',
                                  textColor: Colors.grey.shade400,
                                ),

                                const SizedBox(height: 24),

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    LabelTextUtil(
                                      text: 'Transaction ID',
                                      textColor: Colors.grey[600],
                                    ),
                                    const TitleTextUtil(
                                      text: '3251039750025',
                                      fontWeight: FontWeight.w600,
                                      size: TitleSize.small,
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 16),

                                // Total Points
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    LabelTextUtil(
                                      text: 'Total Points',
                                      textColor: Colors.grey[600],
                                    ),
                                    const TitleTextUtil(
                                      text: '-59pts',
                                      fontWeight: FontWeight.bold,
                                      size: TitleSize.small,
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 24),

                                // Add Points Button
                                SizedBox(
                                  width: double.infinity,
                                  height: 50,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      // Add points action
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                      elevation: 0,
                                    ),
                                    child: const LabelTextUtil(
                                      text: 'Add Points',
                                      isOnInverseSurface: true,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 12),

                                // Download Button
                                SizedBox(
                                  width: double.infinity,
                                  height: 50,
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      // Download action
                                    },
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.black,
                                      side: BorderSide(
                                        color: Colors.grey.shade300,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                    ),
                                    icon: const Icon(
                                      Icons.download_outlined,
                                      size: 20,
                                    ),
                                    label: const LabelTextUtil(
                                      text: 'Download',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 40),

                          Column(
                            children: [
                              const BodyTextUtil(
                                text: "Don't find what you were looking for?",
                                isOnInverseSurface: true,
                                size: BodySize.medium,
                                textAlignment: TextAlign.center,
                              ),
                              TextButton(
                                onPressed: () {
                                  // Navigate to help/support
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: const Size(0, 0),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  overlayColor: Colors
                                      .transparent, // Remove splash effect
                                ),
                                child: const BodyTextUtil(
                                  text: 'Go to Help/Support',
                                  size: BodySize.medium,
                                  textColor: Colors.amber,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
