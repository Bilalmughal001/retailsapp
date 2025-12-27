import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:country_picker/country_picker.dart';
import 'package:retails_app/instituteApp/login/verify_phone.dart';
import '../AppColors/Colours.dart';
import '../Signup/SignupScreen.dart';

class AddPhone extends StatefulWidget {
  const AddPhone({super.key});

  @override
  State<AddPhone> createState() => _AddPhoneState();
}

class _AddPhoneState extends State<AddPhone> {
  final TextEditingController phoneController = TextEditingController();
  Country selectedCountry = Country(
    phoneCode: '92',
    countryCode: 'PK',
    e164Sc: 0,
    geographic: true,
    level: 1,
    name: 'Pakistan',
    example: 'Pakistan',
    displayName: 'Pakistan',
    displayNameNoCountryCode: 'PK',
    e164Key: '',
  );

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

                            // Label
                            Text(
                              'Your Phone number',
                              style: TextStyle(
                                color: AppColors.text,
                                fontSize: 14 * w,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(height: 6 * h),

                            // 📞 Country Picker + Phone Input
                            Row(
                              children: [
                                // 🌍 Country Code Selector
                                GestureDetector(
                                  onTap: () {
                                    showCountryPicker(
                                      context: context,
                                      showPhoneCode: true,
                                      onSelect: (Country country) {
                                        setState(() {
                                          selectedCountry = country;
                                        });
                                      },
                                    );
                                  },
                                  child: Container(
                                    height: 64 * h,
                                    width: 100 * w,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: primaryColor.withOpacity(0.6),
                                        width: 1.2,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    padding: EdgeInsets.symmetric(horizontal: 10 * w),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          selectedCountry.flagEmoji,
                                          style: TextStyle(fontSize: 16 * w),
                                        ),
                                        SizedBox(width: 6 * w),
                                        Text(
                                          "+${selectedCountry.phoneCode}",
                                          style: TextStyle(
                                            fontSize: 13 * w,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.text,
                                          ),
                                        ),
                                        Icon(Icons.arrow_drop_down,
                                            color: Colors.black45, size: 20 * w),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10 * w),

                                // 📱 Phone Number Field
                                Expanded(
                                  child: SizedBox(
                                    height: 64 * h,
                                    child: TextFormField(
                                      controller: phoneController,
                                      keyboardType: TextInputType.phone,
                                      decoration: InputDecoration(
                                        hintText: 'Phone number',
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
                                ),
                              ],
                            ),

                            SizedBox(height: 16 * h),
                            RichText(
                              text: TextSpan(
                                text: 'Already have an account?',
                                style: TextStyle(
                                  color: AppColors.text,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14 * w,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'Sign In',
                                    style: TextStyle(
                                      color: primaryColor,
                                      fontWeight: FontWeight.w400,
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
                          final phoneNumber =
                              '+${selectedCountry.phoneCode}${phoneController.text.trim()}';
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const VerifyPhoneScreen(),
                            ),
                          );
                          debugPrint('Full Phone Number: $phoneNumber');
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

  // 🔸 Common border style method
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
