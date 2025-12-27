import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import '../HomeScreenInstitute/backgrounddecoration.dart';
import 'disbursement_history.dart';

class ReviewExecuteCSV extends StatefulWidget {
  const ReviewExecuteCSV({super.key});

  @override
  State<ReviewExecuteCSV> createState() => _ReviewExecuteCSVState();
}

class _ReviewExecuteCSVState extends State<ReviewExecuteCSV> {
  int _selectedIndex = 2;
  String _selectedPayoutOption = "now"; // default selected radio button

  void _onNavTapped(int index) {
    setState(() => _selectedIndex = index);

    switch (index) {
      case 0:
        Navigator.pushNamed(context, '/home');
        break;
      case 1:
        Navigator.pushNamed(context, '/transactions');
        break;
      case 2:
        break;
      case 3:
        Navigator.pushNamed(context, '/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final scale = width / 390;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Stack(
          children: [
            const BackgroundDecoration(),

            /// 🔹 Scrollable content
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: 20 * scale,
                vertical: 20 * scale,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔹 Back Arrow
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.all(12 * scale),
                    icon: Icon(
                      Icons.arrow_back,
                      size: 28 * scale,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  SizedBox(height: 10 * scale),

                  /// 🔹 Title
                  Text(
                    'Review & Execute\nCSV Payout',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 23 * scale,
                    ),
                  ),
                  SizedBox(height: 10 * scale),

                  /// 🔹 Wallet balance container
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16 * scale),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12 * scale),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Available Wallet Balance",
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 16 * scale,
                          ),
                        ),
                        SizedBox(height: 4 * scale),
                        Text(
                          "\$25,000.00",
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 16 * scale,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20 * scale),

                  /// 🔹 First Disbursement Summary Container
                  _buildDisbursementSummary(
                    scale,
                    title: "Disbursement Summary",
                    payout: "CSV Upload",
                    payoutType: "Bank Transfers",
                    recipients: "52",
                    amount: "\$83,500.00",
                  ),

                  SizedBox(height: 20 * scale),

                  /// 🔹 Second Disbursement Summary Container (Updated)
                  _buildDisbursementSummary(
                    scale,
                    title: "Payout Breakdown",
                    payout: "Total Recipients",
                    payoutType: "Unique Banks",
                    recipients: "52",
                    amount: "\$83,500.00",
                    showAsBreakdown: true,
                  ),

                  SizedBox(height: 20 * scale),

                  /// 🔹 Schedule Payout Section (New)
                  _buildSchedulePayoutSection(scale),

                  SizedBox(height: 20 * scale),

                  Center(
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>DisbursementHistory()));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6A3D0C), // brown color
                          padding: EdgeInsets.symmetric(
                            vertical: 14 * scale,
                            horizontal: 24 * scale,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30 * scale), // 🔹 more rounded corners
                          ),
                          elevation: 4, // optional: gives soft shadow
                        ),
                        child: Text(
                          "Proceed to Confirm Payout",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16 * scale,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),

      /// 🔹 Bottom Navigation
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 10,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              _buildNavItem(AppImages.navarrow, 0),
              _buildNavItem(AppImages.navcard, 1),
              const SizedBox(width: 40),
              _buildNavItem(AppImages.navcloud, 2),
              _buildNavItem(AppImages.navprofile, 3),
            ],
          ),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        elevation: 6,
        shape: const CircleBorder(),
        onPressed: () {
          Navigator.pushNamed(context, '/scan');
        },
        child: Image.asset(
          AppImages.navscan,
          color: AppColors.text1,
          height: 30 * scale,
        ),
      ),
    );
  }

  /// 🟢 Reusable Disbursement Summary Container
  Widget _buildDisbursementSummary(
      double scale, {
        required String title,
        required String payout,
        required String payoutType,
        required String recipients,
        required String amount,
        bool showAsBreakdown = false,
      }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20 * scale),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12 * scale),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.text1),
            ),
            padding: const EdgeInsets.all(8.0),
            child: showAsBreakdown
                ? Column(
              children: [
                _buildSummaryRow("Total Recipients", "52"),
                _buildSummaryRow("Unique Banks", "12"),
                _buildSummaryRow(
                    "Average Payout per Recipient", "\$83,500.00"),
              ],
            )
                : Column(
              children: [
                _buildSummaryRow("Payout", payout),
                _buildSummaryRow("Payout Type", payoutType),
                _buildSummaryRow("Number of Recipients", recipients),
                _buildSummaryRow("Total Payout Amount", amount),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 🟢 Schedule Payout Section
  Widget _buildSchedulePayoutSection(double scale) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20 * scale),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12 * scale),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Schedule Payout",
            style: TextStyle(
              fontSize: 18 * scale,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),

          /// Option 1 - Pay Now
          _buildRadioOption(
            scale,
            title: "Pay Now (Immediate execution)",
            value: "now",
          ),

          /// Option 2 - Schedule for Later
          _buildRadioOption(
            scale,
            title: "Schedule for Later",
            value: "later",
          ),

          const SizedBox(height: 10),

          /// Date and Time Container
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(14 * scale),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(10 * scale),
            ),
            child: Text(
              "16th Nov, 2023 — 09:30 AM",
              style: TextStyle(
                fontSize: 15 * scale,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🟢 Radio Button Option
  Widget _buildRadioOption(double scale,
      {required String title, required String value}) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPayoutOption = value;
        });
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(vertical: 6 * scale),
        padding: EdgeInsets.all(14 * scale),
        decoration: BoxDecoration(
          border: Border.all(
            color: _selectedPayoutOption == value
                ? AppColors.primaryColor
                : Colors.grey,
          ),
          borderRadius: BorderRadius.circular(10 * scale),
        ),
        child: Row(
          children: [
            Container(
              height: 20 * scale,
              width: 20 * scale,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primaryColor, width: 2),
              ),
              child: _selectedPayoutOption == value
                  ? Center(
                child: Container(
                  height: 10 * scale,
                  width: 10 * scale,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
              )
                  : null,
            ),
            SizedBox(width: 10 * scale),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15 * scale,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🟢 Helper Row
  Widget _buildSummaryRow(String left, String right) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 160,
            child: Text(
              left,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.text1,
              ),
            ),
          ),
          Expanded(
            child: Text(
              right,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              textAlign: TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }

  /// 🟢 Navigation Item
  Widget _buildNavItem(String path, int index) {
    final scale = MediaQuery.of(context).size.width / 390;
    final bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _onNavTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(vertical: 6 * scale),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              path,
              color: isSelected ? AppColors.primaryColor : AppColors.text1,
              height: 25 * scale,
            ),
            if (isSelected)
              Container(
                margin: EdgeInsets.only(top: 4 * scale),
                height: 3,
                width: 30 * scale,
                color: AppColors.primaryColor,
              ),
          ],
        ),
      ),
    );
  }
}
