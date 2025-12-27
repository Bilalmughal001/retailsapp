import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/wallet_send_money/transfer_money.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';

class DigitalWallet extends StatefulWidget {
  const DigitalWallet({super.key});

  @override
  State<DigitalWallet> createState() => _DigitalWalletState();
}

class _DigitalWalletState extends State<DigitalWallet> {
  int selectedWallet = 0; // ✅ first one selected by default

  final List<Map<String, String>> walletList = [
    {'image': AppImages.paypal, 'title': 'Paypal'},
    {'image': AppImages.wave, 'title': 'Wave'},
    {'image': AppImages.yonna, 'title': 'Yonna'},
    {'image': AppImages.aps, 'title': 'APS'},
    {'image': AppImages.wise, 'title': 'Wise'},
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final w = screenWidth / 390;
    final h = screenHeight / 844;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.screencolor,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20 * w, vertical: 40 * h),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔙 Back button
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 38 * h,
                    width: 38 * w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.primaryColor,
                        width: 2,
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.only(left: 5),
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.primaryColor,
                        size: 18,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20 * h),

                // 🧾 Title
                Text(
                  "Wallet Transfer",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 24 * w,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 6 * h),
                Text(
                  "Search or select recipients bank",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 16 * w,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                SizedBox(height: 24 * h),

                // 🔍 Search bar
                Container(
                  height: 45,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: AppColors.screencolor1,
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search",
                      prefixIcon: Icon(Icons.search, color: AppColors.text1),
                      fillColor: Colors.transparent,
                      filled: true,
                      contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.grey.shade400,
                          width: 1,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppColors.primaryColor,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 30 * h),

                // 💳 Wallet list
                Column(
                  children: List.generate(walletList.length, (index) {
                    final isSelected = selectedWallet == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedWallet = index;
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.only(bottom: 14 * h),
                        padding: EdgeInsets.symmetric(
                            horizontal: 14 * w, vertical: 10 * h),
                        decoration: BoxDecoration(
                          color: Colors.white, // ✅ always white
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              blurRadius: 4,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            // 🖼 Wallet Image
                            Image.asset(
                              walletList[index]['image']!,
                              height: 40,
                              width: 40,
                            ),
                            SizedBox(width: 12 * w),

                            // 📝 Wallet Name
                            Expanded(
                              child: Text(
                                walletList[index]['title']!,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? AppColors.primaryColor
                                      : Colors.black,
                                ),
                              ),
                            ),

                            // 🔘 Radio Button
                            Radio<int>(
                              value: index,
                              groupValue: selectedWallet,
                              activeColor: AppColors.primaryColor,
                              onChanged: (value) {
                                setState(() {
                                  selectedWallet = value!;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),

                SizedBox(height: 30 * h),

                // 🔘 Continue Button
                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>TransferMoneyWallet()));
                  },
                  child: Container(
                    height: 48,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.primaryColor,
                    ),
                    child: const Center(
                      child: Text(
                        "Continue",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 40 * h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
