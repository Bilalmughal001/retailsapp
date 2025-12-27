import 'package:flutter/material.dart';

import '../AppColors/Colours.dart';

class BackgroundDecoration extends StatelessWidget {
  const BackgroundDecoration({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // Define proportional circle sizes relative to screen width
    final topCircleSize = size.width * 0.7; // ~60% of screen width
    final bottomCircleSize = size.width * 1.3; // ~90% of screen width

    return  Stack(
        children: [
          // Top Right Circle
          Positioned(
            top: size.height * 0.05, // 5% from top
            right: -topCircleSize * 0.5, // half outside screen for design flair
            child: Container(
              width: topCircleSize,
              height: topCircleSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.screencolor1,
              ),
              child: Center(
                child: Container(
                  width: topCircleSize * 0.6,
                  height: topCircleSize * 0.6,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.screencolor,
                  ),
                ),
              ),
            ),
          ),

          // Bottom Left Circle
          Positioned(
            bottom: -bottomCircleSize * 0.3,
            left: -bottomCircleSize * 0.30,
            child: Container(
              width: bottomCircleSize,
              height: bottomCircleSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.screencolor1,
              ),
              child: Center(
                child: Container(
                  width: bottomCircleSize * 0.6,
                  height: bottomCircleSize * 0.6,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.screencolor,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
  }
}
