import 'package:flutter/material.dart';

import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import 'FAQs.dart';
import 'Notification.dart';
import 'language.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  String selectedExport = '';
  String selectedFilter = '7 days';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    final scale = width / 390; // ✅ base scale for responsiveness

    final topCircleSize = width * 0.7;
    final bottomCircleSize = width * 1.3;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: Stack(
        children: [
          // ✅ Background Circles
          Positioned(
            top: height * 0.05,
            right: -topCircleSize * 0.5,
            child: _buildCircle(topCircleSize, AppColors.screencolor1),
          ),
          Positioned(
            bottom: -bottomCircleSize * 0.09,
            left: -bottomCircleSize * 0.4,
            child: _buildCircle(bottomCircleSize, AppColors.screencolor1),
          ),

          // ✅ Foreground Content
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: 20 * scale,
                vertical: 25 * scale,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Back Button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 48 * scale,
                      width: 46 * scale,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12 * scale),
                        border: Border.all(
                          color: AppColors.primaryColor,
                          width: 1.5,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(left: 10 * scale),
                        child: Icon(
                          Icons.arrow_back_ios,
                          size: 20 * scale,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 6 * scale),

                  // 🔹 Title
                  Padding(
                    padding: const EdgeInsets.only(left: 1,top: 20),
                    child: Text(
                      'Settings',
                      style: TextStyle(
                        fontSize: 25 * scale,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 20 * scale),
                  Row(
                    children: [
                      Icon(Icons.notifications_outlined,color: AppColors.primaryColor,size: 24,),
                      SizedBox(width: 20,),
                      GestureDetector(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> NotificationScreen()));
                          },
                          child: Text("Notification",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.primaryColor),))
                    ],
                  ),
                  SizedBox(height: 20,),
                  Row(
                    children: [
                      Image.asset(AppImages.faq,height: 24,width: 24,color: AppColors.primaryColor,),
                      SizedBox(width: 20,),
                      GestureDetector(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> FAQs()));
                          },
                          child: Text("FAQ’s",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.primaryColor),))
                    ],
                  ),
                  SizedBox(height: 20,),
                  Row(
                    children: [
                      Image.asset(AppImages.star,height: 24,width: 24,color: AppColors.primaryColor,),
                      SizedBox(width: 20,),
                      GestureDetector(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> LanguageScreen()));
                          },
                          child: Text("Languages",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.primaryColor),))
                    ],
                  ),
                  SizedBox(height: 20,),
                  Row(
                    children: [
                      Image.asset(AppImages.logout,height: 24,width: 24,color: AppColors.primaryColor,),
                      SizedBox(width: 20,),
                      Text("Logout",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.primaryColor),)
                    ],
                  ),
                  SizedBox(height: 480,),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Background Circle
  Widget _buildCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: Center(
        child: Container(
          width: size * 0.6,
          height: size * 0.6,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.screencolor,
          ),
        ),
      ),
    );
  }
}
