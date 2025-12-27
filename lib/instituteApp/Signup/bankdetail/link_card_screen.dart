import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/Signup/bankdetail/successful_link.dart';
import '../../AppColors/Colours.dart';
import '../../AppImages/AppImages.dart';

class LinkCardScreen extends StatefulWidget {
  const LinkCardScreen({super.key});

  @override
  State<LinkCardScreen> createState() => _LinkCardScreenState();
}

class _LinkCardScreenState extends State<LinkCardScreen> {
  bool saveCard = false;

  @override
  Widget build(BuildContext context) {
    final primaryColor = AppColors.primaryColor;

    // MediaQuery values for responsiveness
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: primaryColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back Button
            Padding(
              padding: EdgeInsets.only(left: width * 0.04, top: height * 0.02),
              child: IconButton.outlined(
                style: IconButton.styleFrom(
                  side: const BorderSide(color: Colors.white, width: 1),
                  padding: EdgeInsets.all(width * 0.015),
                  minimumSize: Size(width * 0.08, width * 0.08),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: width * 0.045,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),

            SizedBox(height: height * 0.02),

            // White Container
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.06,
                  vertical: height * 0.02,
                ),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),

                // No scrolling; content adjusted to fit
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      'Link Your Card',
                      style: TextStyle(
                        fontSize: width * 0.06,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                    SizedBox(height: height * 0.005),
                    Text(
                      'Add a Card or debit card to deposit and withdraw funds',
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: width * 0.035,
                      ),
                    ),
                    SizedBox(height: height * 0.025),

                    // Card Image
                    Center(
                      child: Image.asset(
                        AppImages.bankcard,
                        height: height * 0.1,
                      ),
                    ),

                    SizedBox(height: height * 0.03),

                    // Card Number
                    Text(
                      "Card Number",
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: width * 0.04,
                      ),
                    ),
                    SizedBox(height: height * 0.008),
                    TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: "0000 0000 0000 0000",
                        hintStyle: TextStyle(fontSize: width * 0.035),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    SizedBox(height: height * 0.015),

                    // Account Holder Name
                    Text(
                      "Account Holder Name (Auto-filled)",
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: width * 0.04,
                      ),
                    ),
                    SizedBox(height: height * 0.008),
                    TextField(
                      readOnly: true,
                      controller: TextEditingController(text: "JOHN D. DOE"),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    SizedBox(height: height * 0.015),

                    // Expiry + CVC Row
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Expiry Date (MM/YY)",
                                style: TextStyle(
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: width * 0.04,
                                ),
                              ),
                              SizedBox(height: height * 0.008),
                              TextField(
                                keyboardType: TextInputType.datetime,
                                decoration: InputDecoration(
                                  hintText: "MM/YY",
                                  hintStyle: TextStyle(fontSize: width * 0.035),
                                  filled: true,
                                  fillColor: Colors.grey.shade100,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: width * 0.04),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "CVC",
                                style: TextStyle(
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: width * 0.04,
                                ),
                              ),
                              SizedBox(height: height * 0.008),
                              TextField(
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: "123",
                                  hintStyle: TextStyle(fontSize: width * 0.035),
                                  filled: true,
                                  fillColor: Colors.grey.shade100,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: height * 0.015),

                    // Checkbox
                    Row(
                      children: [
                        Checkbox(
                          value: saveCard,
                          activeColor: primaryColor,
                          onChanged: (val) {
                            setState(() {
                              saveCard = val ?? false;
                            });
                          },
                        ),
                        Expanded(
                          child: Text(
                            "Save card for future transactions",
                            style: TextStyle(fontSize: width * 0.035),
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Verify Button
                    SizedBox(
                      width: double.infinity,
                      height: height * 0.06,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>SuccessScreen()));
                        },
                        child: Text(
                          "Verify & Link Card",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: width * 0.04,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
