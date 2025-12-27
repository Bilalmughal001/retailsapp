import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/Signup/bankdetail/successful_link.dart';
import '../../AppColors/Colours.dart';
import '../../AppImages/AppImages.dart';
import 'link_card_screen.dart';

class LinkBankScreen extends StatefulWidget {
  const LinkBankScreen({super.key});

  @override
  State<LinkBankScreen> createState() => _LinkBankScreenState();
}

class _LinkBankScreenState extends State<LinkBankScreen> {
  String? selectedBank;
  bool saveCard = false;

  @override
  Widget build(BuildContext context) {
    final primaryColor = AppColors.primaryColor;
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: primaryColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Back Button
            Padding(
              padding: EdgeInsets.only(
                left: width * 0.04,
                top: height * 0.02,
              ),
              child: IconButton.outlined(
                style: IconButton.styleFrom(
                  side: const BorderSide(color: Colors.white, width: 1),
                  padding: EdgeInsets.all(width * 0.015),
                  minimumSize: Size(width * 0.08, width * 0.08),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(width * 0.025),
                  ),
                  backgroundColor: Colors.transparent,
                ),
                icon: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: width * 0.04,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),

            SizedBox(height: height * 0.02),

            // White Rounded Container
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.vertical(top: Radius.circular(width * 0.08)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height * 0.02),

                      // Title
                      Text(
                        'Link Your Bank',
                        style: TextStyle(
                          fontSize: width * 0.055,
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                      SizedBox(height: height * 0.005),
                      Text(
                        'Add a bank account to deposit and withdraw funds',
                        style: TextStyle(
                          color: primaryColor,
                          fontSize: width * 0.035,
                        ),
                      ),
                      SizedBox(height: height * 0.03),

                      // Bank Image
                      Center(
                        child: Image.asset(
                          AppImages.bank,
                          height: height * 0.15,
                        ),
                      ),

                      SizedBox(height: height * 0.04),

                      // Select Bank
                      Text(
                        "Select Bank",
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: width * 0.04,
                        ),
                      ),
                      SizedBox(height: height * 0.01),
                      DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius:
                            BorderRadius.circular(width * 0.02),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        value: selectedBank,
                        hint: Text(
                          "Choose Major Bank",
                          style: TextStyle(fontSize: width * 0.035),
                        ),
                        items: ["Bank A", "Bank B", "Bank C"]
                            .map(
                              (bank) => DropdownMenuItem(
                            value: bank,
                            child: Text(bank,
                                style: TextStyle(fontSize: width * 0.04)),
                          ),
                        )
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedBank = value;
                          });
                        },
                      ),

                      SizedBox(height: height * 0.02),

                      // Account Number
                      Text(
                        "Account Number / IBAN",
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: width * 0.04,
                        ),
                      ),
                      SizedBox(height: height * 0.01),
                      TextField(
                        style: TextStyle(fontSize: width * 0.04),
                        decoration: InputDecoration(
                          hintText: "Account Number",
                          hintStyle: TextStyle(fontSize: width * 0.035),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius:
                            BorderRadius.circular(width * 0.02),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      SizedBox(height: height * 0.02),

                      // Account Holder Name
                      Text(
                        "Account Holder Name (Auto-filled)",
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: width * 0.04,
                        ),
                      ),
                      SizedBox(height: height * 0.01),
                      TextField(
                        readOnly: true,
                        controller: TextEditingController(text: "JOHN D. DOE"),
                        style: TextStyle(fontSize: width * 0.04),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius:
                            BorderRadius.circular(width * 0.02),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      SizedBox(height: height * 0.02),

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

                      SizedBox(height: height * 0.02),

                      // Button
                      SizedBox(
                        width: double.infinity,
                        height: height * 0.06,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(width * 0.025),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>SuccessScreen()));
                          },
                          child: Text(
                            "Verify & Link Bank",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.025),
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
