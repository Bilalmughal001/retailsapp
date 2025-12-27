import 'package:flutter/material.dart';

import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import 'loan_approve.dart';

class LoanDetail extends StatefulWidget {
  const LoanDetail({super.key});

  @override
  State<LoanDetail> createState() => _LoanDetailState();
}

class _LoanDetailState extends State<LoanDetail> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final scale = width / 390;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Stack(
          children: [
            // 🟤 Fixed Curved Background
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: size.width,
                height: 200 * scale,
                decoration: const BoxDecoration(
                  color: Color(0xFFf3e6d5),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(180),
                  ),
                ),
              ),
            ),

            // 📜 Scrollable Foreground Content
            SingleChildScrollView(
              padding: EdgeInsets.all(16.0 * scale),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔙 Back + Notification
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          height: 38 * scale,
                          width: 38 * scale,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12 * scale),
                            border: Border.all(
                              color: AppColors.primaryColor,
                              width: 2.0,
                            ),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.only(left: 6),
                            child: Icon(
                              Icons.arrow_back_ios,
                              color: AppColors.primaryColor,
                              size: 15,
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          height: 38 * scale,
                          width: 38 * scale,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12 * scale),
                            border: Border.all(
                              color: AppColors.primaryColor,
                              width: 2.0,
                            ),
                          ),
                          child: const Icon(
                            Icons.notifications_outlined,
                            color: AppColors.primaryColor,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30 * scale),

                  // 🟣 Title
                  Text(
                    "Select Loan Details",
                    style: TextStyle(
                      fontSize: 30 * scale,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  SizedBox(height: 20 * scale),

                  // 💳 Loan Amount Card
                  Center(
                    child: Container(
                      height: 186 * scale,
                      width: 327 * scale,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12 * scale),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            AppImages.loan,
                            height: 56 * scale,
                            width: 56 * scale,
                          ),
                          SizedBox(height: 15 * scale),
                          const Text(
                            "Loan Amount Request",
                            style: TextStyle(color: Color(0xFF542D1599)),
                          ),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: '\$125,000',
                                  style: TextStyle(
                                    color: AppColors.primaryColor,
                                    fontSize: 32 * scale,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(
                                  text: '.00',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 32 * scale,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20 * scale),

                  // 🧾 Applicant Info
                  Padding(
                    padding: EdgeInsets.only(left: 15 * scale),
                    child: Text(
                      "Applicant Info",
                      style: TextStyle(
                        fontSize: 15 * scale,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 10 * scale),

                  Padding(
                    padding: EdgeInsets.all(9.0 * scale),
                    child: Container(
                      height: 160 * scale,
                      width: 327 * scale,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12 * scale),
                      ),
                      padding: EdgeInsets.all(16 * scale),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildDetailRow("Name", "John Doe", scale),
                          SizedBox(height: 8 * scale),
                          _buildDetailRow("Phone", "+0120130158", scale),
                          SizedBox(height: 8 * scale),
                          _buildDetailRow("Email", "abc@xyz.com", scale),
                          SizedBox(height: 8 * scale),
                          _buildDetailRow("Wallet ID", "1234-5716566-2", scale),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10 * scale),

                  // 🟩 Figma Design Containers
                  _statusContainer("Credit Score", "78/100", Colors.green.shade50,
                      const Color(0xFF3DBE29), scale),
                  SizedBox(height: 10 * scale),
                  _statusContainer("KYC Status", "Success", Colors.green.shade50,
                      const Color(0xFF3DBE29), scale),
                  SizedBox(height: 10 * scale),
                  _statusContainer("Risk Level", "Medium", Colors.green.shade50,
                      Colors.lightGreen, scale),

                  SizedBox(height: 25 * scale),

                  // 🟠 Buttons Section
                  SizedBox(
                    width: double.infinity,
                    height: 50 * scale,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12 * scale),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> LoanApprove()));
                      },
                      child: Text(
                        "Approve Loan",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16 * scale,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10 * scale),

                  // ❌ Cancel Request Button (No Border)
                  SizedBox(
                    width: double.infinity,
                    height: 50 * scale,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.cancel,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12 * scale),
                        ),
                        elevation: 0, // keeps it flat
                      ),
                      onPressed: () {},
                      child: Text(
                        "Cancel Request",
                        style: TextStyle(
                          color: AppColors.text1,
                          fontSize: 16 * scale,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20 * scale),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Applicant Info Row
  Widget _buildDetailRow(String title, String value, double scale) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14 * scale,
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14 * scale,
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // 🔹 Status Container (for Credit Score, KYC, Risk)
  Widget _statusContainer(
      String title, String value, Color bgColor, Color textColor, double scale) {
    return Center(
      child: Container(
        height: 57 * scale,
        width: 327 * scale,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16 * scale),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20 * scale),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 15 * scale,
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            Container(
              height: 26 * scale,
              width: 75 * scale,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(8 * scale),
              ),
              child: Center(
                child: Text(
                  value,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 13 * scale,
                    fontWeight: FontWeight.w400,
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
