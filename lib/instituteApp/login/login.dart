import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:retails_app/instituteApp/HomeScreenInstitute/HomeScreen.dart';
import '../AppColors/Colours.dart';
import '../Signup/SignupScreen.dart';
import 'addphone.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final primaryColor = AppColors.primaryColor;

    // ✅ MediaQuery values
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // scaling factors
    final w = screenWidth / 390; // base width reference
    final h = screenHeight / 844; // base height reference

    return Scaffold(
      backgroundColor: primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            // 🔸 Header Section
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 24 * w, vertical: 20 * h),
              color: primaryColor,
              child: Text(
                'Welcome to Zenya',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20 * w,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            // 🔸 Main Content Section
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
                padding: EdgeInsets.symmetric(horizontal: 24 * w),
                child: Column(
                  children: [
                    SizedBox(height: 30 * h),

                    // 🔹 Scrollable Content
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Institute Login',
                              style: TextStyle(
                                fontSize: 28 * w,
                                fontWeight: FontWeight.w700,
                                color: AppColors.text,
                              ),
                            ),
                            SizedBox(height: 6 * h),
                            Text(
                              "We'll send you a code. It helps keep your account secure",
                              style: TextStyle(
                                fontSize: 18 * w,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                            ),
                            SizedBox(height: 30 * h),

                            // Email Label
                            Text(
                              'Email Address',
                              style: TextStyle(
                                color: primaryColor,
                                fontSize: 18 * w,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(height: 6 * h),

                            // Email Field
                            SizedBox(
                              width: 0.95 * screenWidth,
                              height: 64 * h,
                              child: TextFormField(
                                controller: emailController,
                                keyboardType: TextInputType.emailAddress,
                                decoration: InputDecoration(
                                  hintText: 'abc@gmail.com',
                                  hintStyle: TextStyle(
                                    color: Colors.black45,
                                    fontSize: 16 * w,
                                  ),
                                  border: _borderStyle(primaryColor),
                                  enabledBorder: _borderStyle(
                                    primaryColor,
                                    opacity: 0.3,
                                  ),
                                  focusedBorder: _borderStyle(
                                    primaryColor,
                                    opacity: 0.6,
                                    width: 1.2,
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16 * w,
                                    vertical: 20 * h,
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: 16 * h),

                            // Password Label
                            Text(
                              'Password',
                              style: TextStyle(
                                color: primaryColor,
                                fontSize: 18 * w,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(height: 6 * h),

                            // Password Field
                            SizedBox(
                              width: 0.95 * screenWidth,
                              height: 64 * h,
                              child: TextFormField(
                                controller: passwordController,
                                obscureText: obscurePassword,
                                decoration: InputDecoration(
                                  hintText: 'Password',
                                  hintStyle: TextStyle(
                                    color: Colors.black45,
                                    fontSize: 16 * w,
                                  ),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      obscurePassword
                                          ? Icons.visibility_off_outlined
                                          : Icons.visibility_outlined,
                                      color: primaryColor.withOpacity(0.6),
                                      size: 22 * w,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        obscurePassword = !obscurePassword;
                                      });
                                    },
                                  ),
                                  border: _borderStyle(primaryColor),
                                  enabledBorder: _borderStyle(
                                    primaryColor,
                                    opacity: 0.3,
                                  ),
                                  focusedBorder: _borderStyle(
                                    primaryColor,
                                    opacity: 0.6,
                                    width: 1.2,
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16 * w,
                                    vertical: 20 * h,
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: 10 * h),

                            // Login without password
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                      builder: (context) => const  AddPhone(),
                                    ),
                                  );
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Login without password",
                                      style: TextStyle(
                                        fontSize: 12 * w,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.text,
                                        decoration: TextDecoration.underline,
                                      ),
                                    ),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      size: 14 * w,
                                      color: AppColors.text,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 16 * h),

                    // 🔹 Proceed Button
                    SizedBox(
                      width: double.infinity,
                      height: 50 * h,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const  HomeScreenInstitute(),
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

                    SizedBox(height: 20 * h),

                    // 🔹 Sign In / Sign Up
                    Center(
                      child: RichText(
                        text: TextSpan(
                          text: 'Have an account? ',
                          style: TextStyle(
                            color: AppColors.text,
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
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                      builder: (context) => const SignUp(),
                                    ),
                                  );
                                },
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 20 * h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  OutlineInputBorder _borderStyle(
      Color color, {
        double opacity = 1.0,
        double width = 1,
      }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: color.withOpacity(opacity), width: width),
    );
  }
}
