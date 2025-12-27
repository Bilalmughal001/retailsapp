import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';

import '../AppColors/Colours.dart';
import '../bank_transfer_money/successful_transfer.dart';
class FingerprintPaymentWallet extends StatefulWidget {
  final double amount;
  final String currencySymbol;
  final String currencyCode;
  final Country? selectedCountry;

  const FingerprintPaymentWallet({
    super.key,
    required this.amount,
    required this.currencySymbol,
    required this.currencyCode,
    this.selectedCountry,
  });

  @override
  State<FingerprintPaymentWallet> createState() => _FingerprintPaymentWalletState();
}

class _FingerprintPaymentWalletState extends State<FingerprintPaymentWallet> {
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width / 390;
    final h = MediaQuery.of(context).size.height / 844;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Padding(
              padding: EdgeInsets.all(16.0 * w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back Button
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 38 * h,
                      width: 38 * w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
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
                  SizedBox(height: 50 * h),

                  // Amount Row (Copied from ConfirmDetail)
                  Container(
                    padding: EdgeInsets.all(12 * w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.transparent,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 8 * h),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            RichText(
                              text: TextSpan(
                                text: '${widget.currencySymbol} ',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 18 * w,
                                  fontWeight: FontWeight.w700,
                                ),
                                children: [
                                  TextSpan(
                                    text: widget.amount.toStringAsFixed(0),
                                    style: TextStyle(
                                      color: widget.amount == 0
                                          ? Colors.grey
                                          : AppColors.primaryColor,
                                      fontSize: 32 * w,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10 * w,
                                vertical: 6 * h,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(50),
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    widget.selectedCountry?.flagEmoji ?? '',
                                    style: TextStyle(fontSize: 18 * w),
                                  ),
                                  SizedBox(width: 6 * w),
                                  Text(
                                    '${widget.selectedCountry?.countryCode ?? ''} (${widget.currencyCode})',
                                    style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 13 * w,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_drop_down,
                                    color: Colors.grey,
                                    size: 18 * w,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10,),
                  Center(
                    child: Text(
                      "Scan Fingerprint for authorize payment",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14 * w,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),

            // Curved Bottom Container
            Align(
              alignment: Alignment.bottomLeft,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 200 * h,
                decoration: const BoxDecoration(
                  color: Color(0xFFf3e6d5),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(180),
                  ),
                ),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SuccessfulTransfer()),
                    );
                  },
                  child: Icon(
                    Icons.fingerprint,
                    size: 55 * w,
                    color: AppColors.primaryColor,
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