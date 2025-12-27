import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import '../wallet_send_money/wallet.dart';

class LoanApprove extends StatefulWidget {
  const LoanApprove({super.key});

  @override
  State<LoanApprove> createState() => _LoanApproveState();
}

class _LoanApproveState extends State<LoanApprove> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final scale = width / 390; // ✅ scaling maintained

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // 📄 Main Content
            Padding(
              padding: EdgeInsets.all(16.0 * scale),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔙 Back Button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 38 * scale,
                      width: 38 * scale,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12 * scale),
                        border: Border.all(
                          color: AppColors.primaryColor,
                          width: 2.0,
                        ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.only(left: 6),
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: AppColors.primaryColor,
                          size: 15,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 150 * scale),

                  // 🟣 Title
                  Center(
                    child: Text(
                      "Loan has been\nSuccessfully Approved",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30 * scale,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),

                  SizedBox(height: 10 * scale),

                  Center(
                    child: Text(
                      "Congratulations! Your loan has been approved.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14 * scale,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),

                  const Spacer(),
                ],
              ),
            ),

            // 🟤 Curved Bottom Container
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: size.width,
                height: 200 * scale,
                decoration: const BoxDecoration(
                  color: Color(0xFFf3e6d5),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(180),
                  ),
                ),
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: 80 * scale, // ✅ moved button slightly down
                      left: 40 * scale,
                      right: 40 * scale,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50 * scale,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12 * scale),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Wallet(),
                            ),
                          );
                        },
                        child: Text(
                          "Done",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16 * scale,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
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
