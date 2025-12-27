import 'package:flutter/material.dart';

import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import '../Signup/SignupScreen.dart';

class Onboard3 extends StatefulWidget {
  const Onboard3({super.key});

  @override
  State<Onboard3> createState() => _Onboard3State();
}

class _Onboard3State extends State<Onboard3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0), // Add padding around
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // Align to start
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 38,
                      width: 38,
                      decoration: BoxDecoration(
                        color: Colors.transparent, // or Colors.white.withOpacity(0.2)
                        borderRadius: BorderRadius.circular(12),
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
                  const SizedBox(height: 20),
                  Center(
                    child: Text("Tell us who you are to \n continue.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Text("Select the option that best describes you. This will personalize your experience.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryColor,
                      ),),
                  ),
                  SizedBox(height: 20,),
                  Container(
                    height: 86,
                    width: 372,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.primaryColor, // Outline color
                        width: 2.0,                    // Border thickness
                      ),
                      borderRadius: BorderRadius.circular(12), // Optional: rounded corners
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Image.asset(
                            AppImages.retailer,
                           height: 36,
                           width: 36,
                           fit: BoxFit.contain,
                          ),
                          SizedBox(width: 20,),
                          Text("Retailer", style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryColor,
                          ),),
                          Spacer(),
                          Icon(Icons.arrow_forward_ios,
                          size: 28,
                            color: AppColors.primaryColor,
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  Container(
                    height: 86,
                    width: 372,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.primaryColor, // Outline color
                        width: 2.0,                    // Border thickness
                      ),
                      borderRadius: BorderRadius.circular(12), // Optional: rounded corners
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Image.asset(
                            AppImages.vector1,
                            height: 36,
                            width: 36,
                            fit: BoxFit.contain,
                          ),
                          SizedBox(width: 20,),
                          Text("Merchant", style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryColor,
                          ),),
                          Spacer(),
                          Icon(Icons.arrow_forward_ios,
                            size: 28,
                            color: AppColors.primaryColor,
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  Container(
                    height: 86,
                    width: 372,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.primaryColor, // Outline color
                        width: 2.0,                    // Border thickness
                      ),
                      borderRadius: BorderRadius.circular(12), // Optional: rounded corners
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Image.asset(
                            AppImages.vector2,
                            height: 36,
                            width: 36,
                            fit: BoxFit.contain,
                          ),
                          SizedBox(width: 20,),
                          Text("Institute", style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryColor,
                          ),),
                          Spacer(),
                          Icon(Icons.arrow_forward_ios,
                            size: 28,
                            color: AppColors.primaryColor,
                          )
                        ],
                      ),
                    ),
                  ),
                ]
              )
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Cream curved background
                  Container(
                    width: 400,
                    height: 200,
                    decoration: const BoxDecoration(
                      color: Color(0xFFf3e6d5),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(180),
                      ),
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Spacer(),
                            GestureDetector(
                              onTap: (){
                               Navigator.push(context, MaterialPageRoute(builder: (context)=> SignUp()));
                              },
                              child: Container(
                                height: 50,
                                width: 346 ,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                alignment: Alignment.center,
                                child: Text("Continue",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 10,),
                            Text("You can link accounts anytime in settings",style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: AppColors.primaryColor
                            ),)
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        )
    ),
    );
  }
}