import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/CVS_UPload/validate_map_fields.dart';

import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import '../HomeScreenInstitute/backgrounddecoration.dart';

class QuickCVSUpload extends StatefulWidget {
  const QuickCVSUpload({super.key});

  @override
  State<QuickCVSUpload> createState() => _QuickCVSUploadState();
}

class _QuickCVSUploadState extends State<QuickCVSUpload> {
  int _selectedIndex = 2; // current tab index (cloud upload tab selected by default)

  void _onNavTapped(int index) {
    setState(() => _selectedIndex = index);

    // TODO: Replace these with your real screen navigation routes
    switch (index) {
      case 0:
        Navigator.pushNamed(context, '/home');
        break;
      case 1:
        Navigator.pushNamed(context, '/transactions');
        break;
      case 2:
      // current screen (Quick CSV Upload)
        break;
      case 3:
        Navigator.pushNamed(context, '/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final scale = width / 390;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Stack(
          children: [
            const BackgroundDecoration(),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20 * scale,
                vertical: 20 * scale,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.all(12 * scale),
                    icon: Icon(
                      Icons.arrow_back,
                      size: 28 * scale,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  SizedBox(height: 10 * scale),

                  Text(
                    'Quick CSV Upload',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 20 * scale,
                    ),
                  ),
                  SizedBox(height: 10 * scale),

                  // Wallet balance container
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16 * scale),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12 * scale),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Available Wallet Balance",
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 16 * scale,
                          ),
                        ),
                        SizedBox(height: 4 * scale),
                        Text(
                          "\$25,000.00",
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 16 * scale,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20 * scale),

                  // Upload box
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20 * scale),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12 * scale),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 20 * scale),

                        DottedBorder(
                          color: AppColors.text1,
                          strokeWidth: 2,
                          dashPattern: const [6, 3],
                          borderType: BorderType.RRect,
                          radius: Radius.circular(12 * scale),
                          child: Container(
                            width: double.infinity,
                            height: 200 * scale,
                            alignment: Alignment.center,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  AppImages.navcloud,
                                  color: AppColors.text1,
                                  height: 48 * scale,
                                ),
                                SizedBox(height: 12 * scale),
                                Text(
                                  "Drag & Drop your CSV file here",
                                  style: TextStyle(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16 * scale,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 12 * scale),
                                Container(
                                  height: 40 * scale,
                                  width: 200 * scale,
                                  decoration: BoxDecoration(
                                    color: AppColors.screencolor1,
                                    borderRadius:
                                    BorderRadius.circular(30 * scale),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "or Click to Browse",
                                      style: TextStyle(
                                        color: AppColors.primaryColor,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16 * scale,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(height: 30 * scale),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Accepted format: .csv",
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w400,
                                fontSize: 14 * scale,
                              ),
                            ),
                            SizedBox(height: 8 * scale),
                            Text(
                              "Max file size: 5MB",
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w400,
                                fontSize: 14 * scale,
                              ),
                            ),
                            SizedBox(height: 24 * scale),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                    const ValidateMapField(),
                                  ),
                                );
                              },
                              child: Text(
                                "Download CSV template",
                                style: TextStyle(
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16 * scale,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ✅ Updated bottom navigation bar (clickable + animated)
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 10,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              _buildNavItem(AppImages.navarrow, 0),
              _buildNavItem(AppImages.navcard, 1),
              const SizedBox(width: 40),
              _buildNavItem(AppImages.navcloud, 2),
              _buildNavItem(AppImages.navprofile, 3),
            ],
          ),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        elevation: 6,
        shape: const CircleBorder(),
        onPressed: () {
          Navigator.pushNamed(context, '/scan');
        },
        child: Image.asset(
          AppImages.navscan,
          color: AppColors.text1,
          height: 30 * scale,
        ),
      ),
    );
  }

  /// 🟢 Updated reusable navigation item with tap & animation
  Widget _buildNavItem(String path, int index) {
    final scale = MediaQuery.of(context).size.width / 390;
    final bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _onNavTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(vertical: 6 * scale),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              path,
              color: isSelected ? AppColors.primaryColor : AppColors.text1,
              height: 25 * scale,
            ),
            if (isSelected)
              Container(
                margin: EdgeInsets.only(top: 4 * scale),
                height: 3,
                width: 30 * scale,
                color: AppColors.primaryColor,
              ),
          ],
        ),
      ),
    );
  }
}
