import 'package:flutter/material.dart';
import '../../AppColors/Colours.dart';
import '../../AppImages/AppImages.dart';
import '../bankdetail/banklink.dart';

class ConfirmIdentity extends StatefulWidget {
  const ConfirmIdentity({super.key});

  @override
  State<ConfirmIdentity> createState() => _ConfirmIdentityState();
}

class _ConfirmIdentityState extends State<ConfirmIdentity> {
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Stack(
          children: [
            // MAIN CONTENT ABOVE THE CURVED CONTAINER
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: w * 0.04),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // BACK BUTTON
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: h * 0.045,
                      width: h * 0.045,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(h * 0.015),
                        border: Border.all(
                          color: AppColors.primaryColor,
                          width: w * 0.005,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(left: w * 0.015),
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: AppColors.primaryColor,
                          size: h * 0.018,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.025),

                  // TITLE
                  Center(
                    child: Text(
                      "Verify Your Identity",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: h * 0.038,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.02),

                  // SUBTEXT
                  Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: w * 0.25),
                      child: Text(
                        "Please upload valid ID to unlock full access",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: h * 0.017,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.025),

                  Text(
                    "Required",
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: h * 0.02,
                    ),
                  ),
                  SizedBox(height: h * 0.012),

                  // ID CARD CONTAINER
                  Container(
                    height: h * 0.09,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(h * 0.015),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: w * 0.03),
                      child: Row(
                        children: [
                          Container(
                            height: h * 0.06,
                            width: h * 0.06,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(h * 0.012),
                            ),
                            child: Image.asset(AppImages.idf, fit: BoxFit.contain),
                          ),
                          SizedBox(width: w * 0.03),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'ID\n',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: h * 0.019,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(
                                  text: 'Processing',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: h * 0.017,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          Icon(Icons.check, size: h * 0.04, color: Colors.green),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.015),

                  // SELFIE CONTAINER
                  Container(
                    height: h * 0.09,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(h * 0.015),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: w * 0.03),
                      child: Row(
                        children: [
                          Container(
                            height: h * 0.06,
                            width: h * 0.06,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(h * 0.012),
                            ),
                            child: Image.asset(AppImages.facescan, fit: BoxFit.contain),
                          ),
                          SizedBox(width: w * 0.03),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Selfie\n',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: h * 0.019,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(
                                  text: 'Processing',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: h * 0.017,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          Icon(Icons.check, size: h * 0.04, color: Colors.green),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.55),
                ],
              ),
            ),

            // BOTTOM CURVED CONTAINER
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                width: double.infinity,
                height: h * 0.33,
                decoration: BoxDecoration(
                  color: const Color(0xFFf3e6d5),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(h * 0.22),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    top: h * 0.23,
                    left: w * 0.05,
                    right: w * 0.05,
                  ),
                  child: SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>LinkBankOrCardScreen()));
                          },
                          child: Container(
                            height: h * 0.06,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor,
                              borderRadius: BorderRadius.circular(h * 0.015),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              "Done",
                              style: TextStyle(
                                fontSize: h * 0.022,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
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
