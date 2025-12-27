import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import 'link_your_bank_account.dart';

class LinkBankAccount extends StatefulWidget {
  const LinkBankAccount({super.key});

  @override
  State<LinkBankAccount> createState() => _LinkBankAccountState();
}

class _LinkBankAccountState extends State<LinkBankAccount> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final scale = width / 390; // Responsive scale

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16 * scale),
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

              SizedBox(height: 250 * scale),

              // 🏦 Bank Info Box
              Container(
                height: 94 * scale,
                width: 340 * scale,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26 * scale),
                  border: Border.all(color: AppColors.text1),
                  color: Colors.white,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Link Bank Account",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16 * scale,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    SizedBox(height: 5 * scale),
                    Text(
                      "Easily add your bank for quick transfers",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 13 * scale,
                        color: AppColors.text1,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // 🟢 Bottom Button
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LinkYourBankAccount(),
                    ),
                  );
                },
                child: Container(
                  height: 50 * scale,
                  width: 327 * scale,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12 * scale),
                    color: AppColors.primaryColor,
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          AppImages.pad,
                          height: 18 * scale,
                          width: 18 * scale,
                        ),
                        SizedBox(width: 5 * scale),
                        Text(
                          "Linked Bank Account",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14 * scale,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 40 * scale),
            ],
          ),
        ),
      ),
    );
  }
}
