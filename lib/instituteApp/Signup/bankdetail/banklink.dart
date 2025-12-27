import 'package:flutter/material.dart';
import '../../AppColors/Colours.dart';
import '../../AppImages/AppImages.dart';
import 'link_card_screen.dart';
import 'link_your_bank.dart';

class LinkBankOrCardScreen extends StatelessWidget {
  const LinkBankOrCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen size
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Custom Back Button
              IconButton.outlined(
                style: IconButton.styleFrom(
                  side: BorderSide(
                    color: AppColors.primaryColor,
                    width: 1,
                  ),
                  padding: EdgeInsets.all(width * 0.015),
                  minimumSize: Size(width * 0.1, width * 0.1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(width * 0.025),
                  ),
                  backgroundColor: Colors.transparent,
                ),
                icon: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: AppColors.primaryColor,
                  size: width * 0.04,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),

              SizedBox(height: height * 0.015),

              // Bank Icon Image
              Center(
                child: Image.asset(
                  AppImages.bank,
                  width: width * 0.55,
                  height: height * 0.22,
                ),
              ),

              SizedBox(height: height * 0.04),

              // Title
              Center(
                child: Text(
                  'Link Your Bank or Card',
                  style: TextStyle(
                    fontSize: width * 0.075,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),

              SizedBox(height: height * 0.015),

              // Subtitle
              Center(
                child: Text(
                  'Add a bank account or debit card\nto deposit and withdraw funds',
                  style: TextStyle(
                    fontSize: width * 0.045,
                    fontWeight: FontWeight.w400,
                    color: AppColors.primaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(height: height * 0.04),

              // Bank Account Button
              Container(
                height: height * 0.1,
                width: width,
                margin: EdgeInsets.only(bottom: height * 0.02),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primaryColor),
                  borderRadius: BorderRadius.circular(width * 0.05),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: width * 0.04,
                    vertical: height * 0.015,
                  ),
                  leading: Image.asset(
                    AppImages.bank,
                    width: width * 0.09,
                    height: width * 0.09,
                  ),
                  title: Text(
                    'Bank Account',
                    style: TextStyle(
                      fontSize: width * 0.045,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  trailing: Icon(
                    Icons.chevron_right,
                    color: AppColors.primaryColor,
                    size: width * 0.06,
                  ),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const LinkBankScreen()),
                    );
                  },
                ),
              ),

              // Debit / Credit Card Button
              Container(
                height: height * 0.1,
                width: width,
                margin: EdgeInsets.only(bottom: height * 0.02),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primaryColor),
                  borderRadius: BorderRadius.circular(width * 0.05),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: width * 0.04,
                    vertical: height * 0.015,
                  ),
                  leading: Image.asset(
                    AppImages.bankcard,
                    width: width * 0.09,
                    height: width * 0.09,
                  ),
                  title: Text(
                    'Debit or Credit Card',
                    style: TextStyle(
                      fontSize: width * 0.045,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  trailing: Icon(
                    Icons.chevron_right,
                    color: AppColors.primaryColor,
                    size: width * 0.06,
                  ),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>LinkCardScreen()));
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
