import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import '../../AppColors/Colours.dart';
import '../../AppImages/AppImages.dart';
import '../face_id_sign_in/face_id_sign_in.dart';

class Reenter extends StatefulWidget {
  const Reenter({super.key});

  @override
  State<Reenter> createState() => _ReenterState();
}

class _ReenterState extends State<Reenter> {
  final pinController = TextEditingController();

  @override
  void dispose() {
    pinController.dispose();
    super.dispose();
  }

  void _onKeyTap(String value) {
    if (pinController.text.length < 4) {
      pinController.text += value;
    }
    if (pinController.text.length == 4) {
      debugPrint('Entered Passcode: ${pinController.text}');
      Future.delayed(const Duration(milliseconds: 200), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const FaceIDLogin()),
        );
      });
    }
  }

  void _onBackspace() {
    if (pinController.text.isNotEmpty) {
      pinController.text =
          pinController.text.substring(0, pinController.text.length - 1);
    }
  }

  void _onFingerprint() {
    debugPrint('Fingerprint authentication triggered');
    // Add biometric logic here
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final screenHeight = size.height;

    // Responsive dimensions
    final keySize = screenWidth * 0.2;
    final titleFont = screenWidth * 0.07;
    final subTitleFont = screenWidth * 0.035;
    final spacing = screenHeight * 0.03;

    // Button styles
    ButtonStyle numberKeyStyle = ButtonStyle(
      backgroundColor: WidgetStateProperty.all(const Color(0xFFf3e6d5)),
      foregroundColor: WidgetStateProperty.all(AppColors.primaryColor),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      minimumSize: WidgetStateProperty.all(Size(keySize, keySize)),
      elevation: WidgetStateProperty.all(2),
      shadowColor: WidgetStateProperty.all(Colors.black.withOpacity(0.1)),
    );

    ButtonStyle iconOnlyStyle = ButtonStyle(
      backgroundColor: WidgetStateProperty.all(Colors.transparent),
      foregroundColor: WidgetStateProperty.all(AppColors.primaryColor),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      minimumSize: WidgetStateProperty.all(Size(keySize, keySize)),
      elevation: WidgetStateProperty.all(0),
      shadowColor: WidgetStateProperty.all(Colors.transparent),
      overlayColor: WidgetStateProperty.all(Colors.transparent),
    );

    // Reduced PIN circle size
    final defaultPinTheme = PinTheme(
      width: screenWidth * 0.10, // Reduced from 0.13
      height: screenWidth * 0.10,
      textStyle: TextStyle(
        fontSize: screenWidth * 0.045,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryColor,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.primaryColor, width: 2.0),
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(screenWidth * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Button
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  height: screenWidth * 0.1,
                  width: screenWidth * 0.1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: AppColors.primaryColor,
                        width: screenWidth * 0.006),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: screenWidth * 0.015),
                    child: Icon(Icons.arrow_back_ios,
                        color: AppColors.primaryColor,
                        size: screenWidth * 0.04),
                  ),
                ),
              ),

              SizedBox(height: spacing * 1.2),

              // Title
              Padding(
                padding: EdgeInsets.only(left: screenWidth * 0.05),
                child: Center(
                  child: Text(
                    "Re-enter your  4-digit passcode",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: titleFont,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ),

              SizedBox(height: spacing * 0.3),

              Padding(
                padding: EdgeInsets.only(left: screenWidth * 0.05),
                child: Text(
                  "This helps secure your accounts",
                  style: TextStyle(
                    fontSize: subTitleFont,
                    fontWeight: FontWeight.w400,
                    color: AppColors.text1,
                  ),
                ),
              ),

              SizedBox(height: spacing * 3.5),

              // PIN Input
              Center(
                child: Pinput(
                  controller: pinController,
                  length: 4,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: defaultPinTheme.copyWith(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: AppColors.primaryColor,
                          width: screenWidth * 0.008),
                    ),
                  ),
                  submittedPinTheme: defaultPinTheme,
                  pinputAutovalidateMode: PinputAutovalidateMode.disabled,
                  readOnly: true,
                  showCursor: false,
                ),
              ),

              SizedBox(height: spacing * 5),

              // Custom Numeric Keypad
              Expanded(
                child: GridView.count(
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 3,
                  mainAxisSpacing: screenHeight * 0.015,
                  crossAxisSpacing: screenWidth * 0.05,
                  childAspectRatio: 1.4,
                  padding:
                  EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                  children: [
                    _buildNumberKey('1', numberKeyStyle),
                    _buildNumberKey('2', numberKeyStyle),
                    _buildNumberKey('3', numberKeyStyle),
                    _buildNumberKey('4', numberKeyStyle),
                    _buildNumberKey('5', numberKeyStyle),
                    _buildNumberKey('6', numberKeyStyle),
                    _buildNumberKey('7', numberKeyStyle),
                    _buildNumberKey('8', numberKeyStyle),
                    _buildNumberKey('9', numberKeyStyle),
                    _buildFingerprint(iconOnlyStyle),
                    _buildNumberKey('0', numberKeyStyle),
                    _buildBackspace(iconOnlyStyle),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumberKey(String digit, ButtonStyle style) {
    return ElevatedButton(
      style: style,
      onPressed: () => _onKeyTap(digit),
      child: Text(
        digit,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildBackspace(ButtonStyle style) {
    return ElevatedButton(
      style: style,
      onPressed: _onBackspace,
      child: const Icon(Icons.backspace_outlined, size: 26),
    );
  }

  Widget _buildFingerprint(ButtonStyle style) {
    return ElevatedButton(
      style: style,
      onPressed: _onFingerprint,
      child: const Icon(Icons.fingerprint, size: 32),
    );
  }
}
