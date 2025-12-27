import 'package:flutter/material.dart';

import '../AppColors/Colours.dart';
import 'fingerprint_destination_wallet.dart';

class ReviewConfirm extends StatefulWidget {
  const ReviewConfirm({super.key});

  @override
  State<ReviewConfirm> createState() => _ReviewConfirmState();
}

class _ReviewConfirmState extends State<ReviewConfirm> {
  String? _selectedWallet;
  final TextEditingController _noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;
    final scale = width / 390;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: Stack(
        children: [
          // 🟤 Fixed Background Curve
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: width,
              height: height * 0.35,
              decoration: const BoxDecoration(
                color: Color(0xFFf3e6d5),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(180),
                ),
              ),
            ),
          ),

          // 🔹 Foreground Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16 * scale),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20 * scale),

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
                        Container(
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
                      ],
                    ),

                    SizedBox(height: 30 * scale),

                    // 🟣 Title
                    Text(
                      "Review & Confirm",
                      style: TextStyle(
                        fontSize: 30 * scale,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    SizedBox(height: 20 * scale),

                    // 💳 Wallet Selection
                    Center(
                      child: Column(
                        children: [
                          _buildWalletContainer(
                            label: "Destination Wallet",
                            hint: "Select Wallet",
                            balance: "Available Balance: GMD 120,399.00",
                          ),
                          SizedBox(height: 25 * scale),

                          // 📋 Transaction Summary
                          Container(
                            width: 327 * scale,
                            padding: EdgeInsets.all(16 * scale),
                            decoration: BoxDecoration(
                              color: AppColors.Containerbackground,
                              borderRadius: BorderRadius.circular(14 * scale),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 5,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                    "Transaction Summary",
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                      fontSize: 18 * scale,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                SizedBox(height: 10 * scale),
                                const Divider(),

                                // 🟢 Amount to Send (green)
                                _buildSummaryRow(
                                  "Amount to Send",
                                  "GMD 500.00",
                                  valueColor: Colors.green,
                                ),
                                SizedBox(height: 8 * scale),

                                // 🔴 Transaction Fees
                                _buildSummaryRow(
                                  "Transaction Fees (0.5%)",
                                  "GMD 2.50",
                                  highlight: true,
                                  highlightColor: Colors.red,
                                ),
                                SizedBox(height: 8 * scale),

                                const Divider(),
                                SizedBox(height: 8 * scale),

                                // ⚫ Total Deduction (black)
                                _buildSummaryRow(
                                  "Total Deduction",
                                  "GMD 502.50",
                                  valueColor: Colors.black,
                                  boldValue: true,
                                ),
                                SizedBox(height: 8 * scale),

                                // ⚫ From Wallet (black)
                                _buildSummaryRow(
                                  "From Wallet",
                                  "Local Wallet (GMD)",
                                  valueColor: Colors.black,
                                  boldValue: true,
                                ),
                                SizedBox(height: 8 * scale),

                                // ⚫ Note (black)
                                _buildSummaryRow(
                                  "Note",
                                  "None provided",
                                  valueColor: Colors.black,
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 30 * scale),

                          // 🟢 Convert Button
                          GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>FingerprintDestination()));
                            },
                            child: Container(
                              height: 50 * scale,
                              width: 327 * scale,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12 * scale),
                                color: AppColors.primaryColor,
                              ),
                              child: const Center(
                                child: Text(
                                  "Confirm & Send",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 40 * scale),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔸 Summary Row
  Widget _buildSummaryRow(
      String title,
      String value, {
        bool highlight = false,
        bool boldValue = false,
        bool italicValue = false,
        Color? highlightColor,
        Color? valueColor,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: highlight
                ? (highlightColor ?? Colors.red)
                : (valueColor ?? AppColors.primaryColor),
            fontSize: 14,
            fontWeight:
            boldValue ? FontWeight.w700 : FontWeight.w600,
            fontStyle: italicValue ? FontStyle.italic : FontStyle.normal,
          ),
        ),
      ],
    );
  }

  // 🔹 Wallet Container
  Widget _buildWalletContainer({
    required String label,
    required String hint,
    required String balance,
  }) {
    final width = MediaQuery.of(context).size.width;
    final scale = width / 390;

    return Container(
      height: 138 * scale,
      width: 327 * scale,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12 * scale),
        color: AppColors.Containerbackground,
      ),
      padding: EdgeInsets.all(12 * scale),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: AppColors.primaryColor,
              fontSize: 14 * scale,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8 * scale),
          Container(
            height: 45 * scale,
            width: 269 * scale,
            padding: EdgeInsets.symmetric(horizontal: 12 * scale),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10 * scale),
              border: Border.all(
                color: AppColors.primaryColor.withOpacity(0.5),
                width: 1.5,
              ),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedWallet,
                hint: Text(
                  hint,
                  style: TextStyle(
                    color: AppColors.primaryColor.withOpacity(0.7),
                    fontSize: 14 * scale,
                  ),
                ),
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColors.primaryColor,
                ),
                items: const [
                  DropdownMenuItem(
                    value: "Local Wallet (GMD)",
                    child: Text("Local Wallet (GMD)"),
                  ),
                  DropdownMenuItem(
                    value: "Foreign Wallet (GBP)",
                    child: Text("Foreign Wallet (GBP)"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedWallet = value;
                  });
                },
              ),
            ),
          ),
          SizedBox(height: 5 * scale),
          Text(
            balance,
            style: TextStyle(
              fontSize: 12 * scale,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
