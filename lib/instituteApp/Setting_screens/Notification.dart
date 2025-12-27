import 'package:flutter/material.dart';

import '../AppColors/Colours.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool emailNotification = true;
  bool smsNotification = false;
  bool pushNotification = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    final scale = width / 390;

    final topCircleSize = width * 0.7;
    final bottomCircleSize = width * 1.3;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: Stack(
        children: [
          // 🔵 Background Circles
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

          // 🔹 Main Content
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
                  SizedBox(height: 25 * scale),

                  // 🔹 Title
                  Text(
                    'Notifications',
                    style: TextStyle(
                      fontSize: 26 * scale,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  SizedBox(height: 30 * scale),

                  // 🔔 Email Notification
                  _buildNotificationTile(
                    title: "Email Notifications",
                    subtitle: "Receive alerts via Email.",
                    value: emailNotification,
                    onChanged: (val) {
                      setState(() => emailNotification = val);
                    },
                  ),
                  SizedBox(height: 25 * scale),

                  // 🔔 SMS Notification
                  _buildNotificationTile(
                    title: "SMS Notifications",
                    subtitle: "Receive alerts via SMS.",
                    value: smsNotification,
                    onChanged: (val) {
                      setState(() => smsNotification = val);
                    },
                  ),
                  SizedBox(height: 25 * scale),

                  // 🔔 Push Notification
                  _buildNotificationTile(
                    title: "Push Notifications",
                    subtitle: "Receive alerts via Push.",
                    value: pushNotification,
                    onChanged: (val) {
                      setState(() => pushNotification = val);
                    },
                  ),
                  SizedBox(height: 400,),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔸 Reusable Notification Row
  Widget _buildNotificationTile({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 🔹 Text
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                ),
              ),
              SizedBox(height: 6),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 15,
                  color: AppColors.primaryColor.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),

        // 🔹 Custom Toggle Switch
        GestureDetector(
          onTap: () => onChanged(!value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 52,
            height: 28,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: value ? AppColors.primaryColor : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.primaryColor, width: 1.6),
            ),
            alignment:
            value ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                value ? Colors.white : AppColors.primaryColor,
              ),
            ),
          ),
        ),
      ],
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
