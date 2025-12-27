import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import 'Review_Confirm.dart';

class ConvertCurrency extends StatefulWidget {
  const ConvertCurrency({super.key});

  @override
  State<ConvertCurrency> createState() => _ConvertCurrencyState();
}

class _ConvertCurrencyState extends State<ConvertCurrency> {
  String? _selectedWallet;
  final TextEditingController _noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;
    final scale = width / 390; // base width reference for responsiveness

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: Stack(
        children: [
          // 🟤 Fixed Curved Background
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

          // 🔹 Scrollable Foreground Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16 * scale),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    SizedBox(height: 20 * scale),

                    // 🔙 Back + Notification Row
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
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Convert Currency",
                        style: TextStyle(
                          fontSize: 30 * scale,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    SizedBox(height: 20 * scale),

                    // ✅ Centered Content
                    Center(
                      child: Column(
                        children: [
                          // 💳 Source Wallet
                          _buildWalletContainer(
                            label: "Source Wallet",
                            hint: "Select Wallet",
                            balance: "Available Balance: GMD 120,399.00",
                          ),
                          SizedBox(height: 20 * scale),

                          // 🔄 Swap Icon
                          Container(
                            height: 50 * scale,
                            width: 50 * scale,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.primaryColor,
                            ),
                            child: const Icon(Icons.sync, color: Colors.white),
                          ),
                          SizedBox(height: 20 * scale),

                          // 🟣 Destination Wallet
                          _buildWalletContainer(
                            label: "Destination Wallet",
                            hint: "Select Wallet",
                            balance: "Available Balance: USD 540.50",
                          ),

                          SizedBox(height: 20 * scale),

                          // 💵 Amount Box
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

                          SizedBox(height: 20 * scale),

                          // 📝 Note Label
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Note (Optional)",
                              style: TextStyle(
                                fontSize: 14 * scale,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          SizedBox(height: 8 * scale),

                          // 📝 Text Field
                          SizedBox(
                            height: 72 * scale,
                            width: 327 * scale,
                            child: TextField(
                              controller: _noteController,
                              maxLines: null,
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                hintText:
                                "e.g., Savings deposit, business payment reference....",
                                hintStyle: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14 * scale,
                                ),
                                filled: true,
                                fillColor: Colors.transparent,
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 14 * scale,
                                  horizontal: 12 * scale,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                  BorderRadius.circular(10 * scale),
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
                                    width: 1.5,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius:
                                  BorderRadius.circular(10 * scale),
                                  borderSide: BorderSide(
                                    color: AppColors.primaryColor,
                                    width: 1.8,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 25 * scale),

                          // 🟢 Convert Button
                          GestureDetector(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>ReviewConfirm()));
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
                                  "Convert Now",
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

  // 🔹 Reusable Wallet Container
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
