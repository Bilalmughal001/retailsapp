import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/Signup/verify_identity/scanid.dart';
import '../../AppColors/Colours.dart';
import '../../AppImages/AppImages.dart';

class VerifyIdentity extends StatefulWidget {
  const VerifyIdentity({super.key});

  @override
  State<VerifyIdentity> createState() => _VerifyIdentityState();
}

class _VerifyIdentityState extends State<VerifyIdentity> {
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
              padding: EdgeInsets.all(w * 0.04),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: h * 0.045,
                      width: h * 0.045,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.primaryColor,
                          width: 2.0,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(left: w * 0.015),
                        child: const Icon(
                          Icons.arrow_back_ios,
                          color: AppColors.primaryColor,
                          size: 15,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.025),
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
                  Center(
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
                  SizedBox(height: h * 0.025),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(AppImages.idcard,
                          height: h * 0.12, width: w * 0.22),
                      SizedBox(width: w * 0.03),
                      Image.asset(AppImages.password,
                          height: h * 0.12, width: w * 0.22),
                      SizedBox(width: w * 0.03),
                      Image.asset(AppImages.tax1,
                          height: h * 0.15, width: w * 0.22),
                    ],
                  ),
                  SizedBox(height: h * 0.6),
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
                  padding: EdgeInsets.symmetric(
                      horizontal: w * 0.05, vertical: h * 0.05),
                  child: SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: h * 0.09),
                        GestureDetector(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>Scanid()));
                          },
                          child: Container(
                            height: h * 0.06,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              "Take Photo",
                              style: TextStyle(
                                fontSize: h * 0.022,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: h * 0.015),
                        GestureDetector(
                          onTap: () {
                            // TODO: Add upload logic
                          },
                          child: Container(
                            height: h * 0.06,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              border: Border.all(
                                color: AppColors.primaryColor,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              "Upload Document",
                              style: TextStyle(
                                fontSize: h * 0.022,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryColor,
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
