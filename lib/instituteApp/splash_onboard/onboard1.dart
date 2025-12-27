// onboard_merged.dart
import 'package:flutter/material.dart';

import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import 'onboard2.dart'; // Update path if needed

class Onboard1 extends StatefulWidget {
  const Onboard1({super.key});

  @override
  State<Onboard1> createState() => _Onboard1State();
}

class _Onboard1State extends State<Onboard1> {
  late final PageController _pageController;
  double _currentPage = 0.0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController()
      ..addListener(() {
        setState(() {
          _currentPage = _pageController.page ?? 0;
        });
      });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Responsive scale
  double _scale(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final scaleW = size.width / 375.0;
    final scaleH = size.height / 812.0;
    return scaleW < scaleH ? scaleW : scaleH;
  }

  // Smooth Progress Bar
  Widget _progressBar(double scale) {
    const totalPages = 2;
    final progress = (_currentPage + 1) / totalPages;
    final totalWidth = 341.0 * scale;
    final barHeight = 5.0;

    return Padding(
      padding: EdgeInsets.only(top: 25 * scale),
      child: Center(
        child: SizedBox(
          height: barHeight,
          width: totalWidth,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(2.5),
                ),
              ),
              FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: progress,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(2.5),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Page Builder
  Widget _page({
    required String title,
    required String subtitle,
    required List<Widget> stackChildren,
  }) {
    final scale = _scale(context);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _currentPage < 0.5
              ? [AppColors.primaryColor, AppColors.secondaryColor]
              : [AppColors.primaryColor, const Color(0xFFC9B599)],
          begin: Alignment.bottomLeft,
          end: _currentPage < 0.5 ? Alignment.topRight : Alignment.topCenter,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(bottom: 20 * scale),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _progressBar(scale),
              SizedBox(height: 20 * scale),

              // Image Stack
              SizedBox(
                height: 320 * scale,
                child: Stack(
                  alignment: Alignment.center,
                  children: stackChildren,
                ),
              ),

              SizedBox(height: 20 * scale),

              // Title
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30 * scale),
                child: Text(
                  title,
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontWeight: FontWeight.w800,
                    fontSize: 28 * scale,
                    height: 1.3,
                  ),
                ),
              ),

              SizedBox(height: 16 * scale),

              // Subtitle
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30 * scale),
                child: Text(
                  subtitle,
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontWeight: FontWeight.w400,
                    fontSize: 16 * scale,
                    height: 1.6,
                  ),
                ),
              ),

              const Spacer(),

              // Next / Get Started Button
              Center(
                child: GestureDetector(
                  onTap: () {
                    if (_currentPage < 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      // Navigate to Onboard2 when on last page
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const Onboard2()),
                      );
                    }
                  },
                  child: Container(
                    height: 50,
                    width: 346 * scale,
                    decoration: BoxDecoration(
                      color: AppColors.button1color,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _currentPage >= 1 ? "Next" : "Next",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20 * scale),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scale = _scale(context);

    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const ClampingScrollPhysics(),
        children: [
          // Page 1
          _page(
            title: "One Account.\nGlobal Freedom.",
            subtitle:
            "Send, spend, and save across 148 countries in 60 currencies, securely in one smart account.",
            stackChildren: [
              Image.asset(
                AppImages.cardbackground,
                height: 320 * scale,
                width: 350 * scale,
                fit: BoxFit.contain,
              ),
              Image.asset(
                AppImages.card,
                height: 230 * scale,
                width: 280 * scale,
                fit: BoxFit.contain,
              ),
              Positioned(
                left: 10 * scale,
                top: 30 * scale,
                child: Image.asset(AppImages.test, width: 40, height: 40),
              ),
              Positioned(
                right: 25 * scale,
                bottom: 10 * scale,
                child: Image.asset(AppImages.test2, width: 40, height: 40),
              ),
              Positioned(
                left: 25 * scale,
                bottom: 15 * scale,
                child: Image.asset(AppImages.test1, width: 40, height: 40),
              ),
            ],
          ),

          // Page 2
          _page(
            title: "All Your Finances,\nOne App.",
            subtitle:
            "Track balances, manage cards, and control your money, all in a single, sleek dashboard.",
            stackChildren: [
              Image.asset(
                AppImages.cardbackground,
                height: 320 * scale,
                width: 350 * scale,
                fit: BoxFit.contain,
              ),
              Image.asset(
                AppImages.HomePage,
                height: 230 * scale,
                width: 280 * scale,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ],
      ),
    );
  }
}