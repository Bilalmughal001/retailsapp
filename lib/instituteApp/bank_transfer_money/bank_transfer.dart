import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/bank_transfer_money/transfer_money.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import '../bank_transfer_money/bank_select.dart'; // ✅ Import your Digital Wallet screen here

class BankTransfer extends StatefulWidget {
  const BankTransfer({super.key});

  @override
  State<BankTransfer> createState() => _BankTransferState();
}

class _BankTransferState extends State<BankTransfer> {
  final TextEditingController _phoneController = TextEditingController();
  bool isValidNumber = false;

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(_validateNumber);
  }

  void _validateNumber() {
    setState(() {
      isValidNumber = _phoneController.text.length == 11;
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (isValidNumber) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const BankTransfer()), // ✅ navigate
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter a valid 11-digit phone number."),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final w = screenWidth / 390;
    final h = screenHeight / 844;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.screencolor,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16 * w, vertical: 40 * h),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔙 Back button
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 38 * h,
                    width: 38 * w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.primaryColor,
                        width: 2,
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.only(left: 5),
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.primaryColor,
                        size: 18,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 16 * h),

                // 🧾 Title
                Text(
                  "Bank Transfer",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 24 * w,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "Add account details",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 16 * w,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 20 * h),

                // 📱 Phone Number TextField
                Center(
                  child: Container(
                    height: 42,
                    width: 322,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: AppColors.screencolor1,
                    ),
                    child: TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      maxLength: 11,
                      decoration: InputDecoration(
                        counterText: "",
                        hintText: "IBAN or Account Number",
                        hintStyle: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        border: InputBorder.none,
                        suffixIcon: Container(
                          height: 28,
                          width: 26,
                          margin: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                color: AppColors.primaryColor, width: 2.2),
                          ),
                          child: Icon(
                            Icons.person,
                            color: AppColors.primaryColor,
                            size: 18,
                          ),
                        ),
                      ),
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 140 * h),

                // 💸 Illustration and text
                Center(
                  child: Column(
                    children: [
                      Image.asset(
                        AppImages.fund_transfer,
                        height: 48,
                        width: 60,
                      ),
                      const Text(
                        "Funds Transfer Made Easy",
                        style:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                      ),
                      Text(
                        "Enter recipient’s IBAN or Account Number to begin",
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            color: AppColors.text1),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 290 * h),

                // 🔘 Continue Button
                Center(
                  child: GestureDetector(
                    onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>TransferMoney()));
                    }, // ✅ handle click
                    child: Container(
                      height: 40,
                      width: 317,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: isValidNumber
                            ? AppColors.primaryColor
                            : AppColors.screencolor1,
                      ),
                      child: Center(
                        child: Text(
                          "Continue",
                          style: TextStyle(
                            color:
                            isValidNumber ? Colors.white : Colors.black54,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 40 * h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
