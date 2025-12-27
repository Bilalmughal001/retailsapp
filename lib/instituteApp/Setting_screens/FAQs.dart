import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';

class FAQs extends StatefulWidget {
  const FAQs({super.key});

  @override
  State<FAQs> createState() => _FAQsState();
}

class _FAQsState extends State<FAQs> {
  // Track expanded state for each FAQ
  final Map<int, bool> _expanded = {};

  // FAQ Data from Figma
  final List<Map<String, String>> faqData = [
    {
      "question": "How do I add money to my wallet?",
      "answer":
      "You can add funds via bank transfer, card top-up, or a registered agent."
    },
    {
      "question": "Why is my settlement pending?",
      "answer":
      "Settlements can be pending due to verification, holidays, or bank processing delays. Please check your transaction history for details."
    },
    {
      "question": "What documents are required for KYB?",
      "answer":
      "For KYB, you need: Business registration certificate, Tax ID, Proof of address, Director's ID, and Bank statement."
    },
    {
      "question": "How do I report a fraudulent transaction?",
      "answer":
      "Go to Transactions > Select the transaction > Tap 'Report Issue' > Choose 'Fraud' and submit details. Our team will review within 24 hours."
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    final scale = width / 390; // Base width for scaling

    final topCircleSize = width * 0.7;
    final bottomCircleSize = width * 1.3;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: Stack(
        children: [
          // 🔵 Background Circles
          Positioned(
            top: height * 0.05,
            right: -topCircleSize * 0.5,
            child: _buildCircle(topCircleSize, AppColors.screencolor1),
          ),
          Positioned(
            bottom: -bottomCircleSize * 0.0,
            left: -bottomCircleSize * 0.3,
            child: _buildCircle(bottomCircleSize, AppColors.screencolor1),
          ),

          // 🔹 Main Content
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: 20 * scale,
                vertical: 25 * scale,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Back Button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 48 * scale,
                      width: 46 * scale,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12 * scale),
                        border: Border.all(
                          color: AppColors.primaryColor,
                          width: 1.5,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(left: 10 * scale),
                        child: Icon(
                          Icons.arrow_back_ios,
                          size: 20 * scale,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25 * scale),

                  // 🔹 Title
                  Text(
                    "FAQ's",
                    style: TextStyle(
                      fontSize: 26 * scale,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  SizedBox(height: 30 * scale),

                  // 🔹 FAQ List
                  ...faqData.asMap().entries.map((entry) {
                    final index = entry.key;
                    final faq = entry.value;
                    final isExpanded = _expanded[index] ?? false;

                    return Column(
                      children: [
                        _buildFAQTile(
                          question: faq["question"]!,
                          answer: faq["answer"]!,
                          isExpanded: isExpanded,
                          onTap: () {
                            setState(() {
                              _expanded[index] = !isExpanded;
                            });
                          },
                          scale: scale,
                        ),
                        SizedBox(height: 16 * scale),
                      ],
                    );
                  }).toList(),
                  SizedBox(height: 430,),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔸 Reusable FAQ Expandable Tile
  Widget _buildFAQTile({
    required String question,
    required String answer,
    required bool isExpanded,
    required VoidCallback onTap,
    required double scale,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.all(16 * scale),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16 * scale),
          border: Border.all(
            color: AppColors.primaryColor.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    question,
                    style: TextStyle(
                      fontSize: 16 * scale,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
                Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: AppColors.primaryColor,
                  size: 24 * scale,
                ),
              ],
            ),
            if (isExpanded) ...[
              SizedBox(height: 12 * scale),
              Text(
                answer,
                style: TextStyle(
                  fontSize: 14 * scale,
                  color: AppColors.primaryColor.withOpacity(0.7),
                  height: 1.5,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // 🔹 Background Circle
  Widget _buildCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: Center(
        child: Container(
          width: size * 0.6,
          height: size * 0.6,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.screencolor,
          ),
        ),
      ),
    );
  }
}