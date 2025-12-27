import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import 'Review_Confirm.dart';
import 'SuccessTransaction.dart';

class FingerprintDestination extends StatefulWidget {
  const FingerprintDestination({super.key});

  @override
  State<FingerprintDestination> createState() => _FingerprintDestinationState();
}

class _FingerprintDestinationState extends State<FingerprintDestination> {
  String? _selectedWallet;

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
          // 🟤 Fixed Curved Background
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: width,
              height: height * 0.30,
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
                  children: [
                    SizedBox(height: 20 * scale),

                    // 🔙 Back Button Only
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
                      ],
                    ),

                    SizedBox(height: 90 * scale),

                    Center(
                      child: Column(
                        children: [
                          // 💵 Amount Box (Moved Up)
                          Container(
                            height: 65 * scale,
                            width: 327 * scale,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12 * scale),
                              border: Border.all(
                                color: Colors.grey.shade400,
                                width: 2,
                              ),
                            ),
                            padding: EdgeInsets.all(8 * scale),
                            child: Row(
                              children: [
                                Container(
                                  height: 35 * scale,
                                  width: 96 * scale,
                                  decoration: BoxDecoration(
                                    borderRadius:
                                    BorderRadius.circular(12 * scale),
                                    color: AppColors.primaryColor,
                                  ),
                                  child: const Center(
                                    child: Text(
                                      "GMD",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 30 * scale),
                                Text(
                                  "500.00",
                                  style: TextStyle(
                                    fontSize: 20 * scale,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 25 * scale),

                          // 💳 Destination Wallet (Only one kept)
                          _buildWalletContainer(
                            label: "Destination Wallet",
                            hint: "Select Wallet",
                            balance: "Available Balance: USD 540.50",
                          ),

                          SizedBox(height: 270 * scale),

                          // 🟢 Fingerprint Icon
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SuccessTransaction(),
                                ),
                              );
                            },
                            child: Icon(
                              Icons.fingerprint_outlined,
                              color: AppColors.primaryColor,
                              size: 54,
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
