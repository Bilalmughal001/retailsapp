import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import '../AppColors/Colours.dart';
import '../Signup/SignupScreen.dart';
import 'otp_sucess.dart';

class VerifyPhoneScreen extends StatefulWidget {
  const VerifyPhoneScreen({super.key});

  @override
  State<VerifyPhoneScreen> createState() => _VerifyPhoneScreenState();
}

class _VerifyPhoneScreenState extends State<VerifyPhoneScreen> {
  final List<TextEditingController> otpControllers =
  List.generate(6, (_) => TextEditingController());

  @override
  Widget build(BuildContext context) {
    final primaryColor = AppColors.primaryColor;

    // ✅ Responsive scaling
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final w = screenWidth / 390;
    final h = screenHeight / 844;

    return Scaffold(
      backgroundColor: primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            // 🔹 Custom AppBar
            Container(
              color: primaryColor,
              padding:
              EdgeInsets.symmetric(horizontal: 12 * w, vertical: 12 * h),
              child: Row(
                children: [
                  IconButton.outlined(
                    style: IconButton.styleFrom(
                      side: const BorderSide(color: Colors.white, width: 1),
                      padding: EdgeInsets.all(6 * w),
                      minimumSize: Size(32 * w, 32 * h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10 * w),
                      ),
                      backgroundColor: Colors.transparent,
                    ),
                    icon: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 15 * w,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  SizedBox(width: 8 * w),
                  Text(
                    'OTP Verification',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18 * w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 Main content area
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding:
                  EdgeInsets.symmetric(horizontal: 24 * w, vertical: 30 * h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Verify your Phone Number',
                        style: TextStyle(
                          fontSize: 24 * w,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 6 * h),
                      Text(
                        "Enter the 6-digit verification code sent to +32********7890.",
                        style:
                        TextStyle(fontSize: 14 * w, color: Colors.black54),
                      ),
                      SizedBox(height: 80 * h),

                      // 🔹 OTP Input Fields
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12 * w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(6, (index) {
                            return SizedBox(
                              width: 45 * w,
                              child: TextField(
                                controller: otpControllers[index],
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                maxLength: 1,
                                cursorColor: primaryColor,
                                style: TextStyle(
                                  fontSize: 22 * w,
                                  fontWeight: FontWeight.bold,
                                ),
                                decoration: InputDecoration(
                                  counterText: "",
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: primaryColor.withOpacity(0.7),
                                      width: 1.5,
                                    ),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: primaryColor,
                                      width: 2,
                                    ),
                                  ),
                                ),
                                onChanged: (value) {
                                  if (value.isNotEmpty && index < 5) {
                                    FocusScope.of(context).nextFocus();
                                  } else if (value.isEmpty && index > 0) {
                                    FocusScope.of(context).previousFocus();
                                  }
                                },
                              ),
                            );
                          }),
                        ),
                      ),

                      SizedBox(height: 40 * h),

                      // 🔹 “Didn’t receive code?”
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: 'Didn’t receive code? ',
                            style: TextStyle(
                              color: Colors.black54,
                              fontSize: 14 * w,
                            ),
                            children: [
                              TextSpan(
                                text: 'Resend Now',
                                style: TextStyle(
                                  color: primaryColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14 * w,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // Handle resend
                                  },
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 300 * h),

                      // 🔹 Proceed Button
                      GestureDetector(
                        onTap: (){

                        },
                        child: SizedBox(
                          width: double.infinity,
                          height: 50 * h,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10 * w),
                              ),
                            ),
                            onPressed: () {
                              final otp = otpControllers
                                  .map((controller) => controller.text)
                                  .join();
                              debugPrint("Entered OTP: $otp");

                              // ✅ Navigate to VerificationComplete screen
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                  const VerificationComplete(),
                                ),
                              );
                            },
                            child: Text(
                              'Proceed',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16 * w,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20 * h),

                      // 🔹 Sign In text
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: 'Have an account? ',
                            style: TextStyle(
                              color: Colors.black54,
                              fontSize: 14 * w,
                            ),
                            children: [
                              TextSpan(
                                text: 'Sign In',
                                style: TextStyle(
                                  color: primaryColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14 * w,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                          const SignUp()),
                                    );
                                  },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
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
