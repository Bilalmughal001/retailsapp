import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import '../AppColors/Colours.dart';
import 'fingerprint_payment.dart';

class ConfirmDetail extends StatefulWidget {
  final double amount;
  final String currencySymbol;
  final String currencyCode;
  final Country? selectedCountry;
  final String? selectedReceiver;

  const ConfirmDetail({
    super.key,
    required this.amount,
    required this.currencySymbol,
    required this.currencyCode,
    this.selectedCountry,
    this.selectedReceiver,
  });

  @override
  State<ConfirmDetail> createState() => _ConfirmDetailState();
}

class _ConfirmDetailState extends State<ConfirmDetail> {
  late double amount;
  late String currencySymbol;
  late String currencyCode;
  Country? selectedCountry;
  String? selectedReceiver;

  final List<String> paymentPurposes = [
    "Rent Payment",
    "Utility Bills",
    "Subscription",
    "Shopping",
    "Loan Repayment",
    "Gift",
    "Other",
  ];

  String? selectedPurpose;

  @override
  void initState() {
    super.initState();
    amount = widget.amount;
    currencySymbol = widget.currencySymbol;
    currencyCode = widget.currencyCode;
    selectedCountry = widget.selectedCountry;
    selectedReceiver = widget.selectedReceiver;
  }

  void _selectCountry() {
    // Optional: keep if you want to allow changing country
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width / 390;
    final h = MediaQuery.of(context).size.height / 844;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16 * w, vertical: 40 * h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back Button
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 38 * h,
                    width: 38 * w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.primaryColor, width: 2),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.only(left: 5),
                      child: Icon(Icons.arrow_back_ios, color: AppColors.primaryColor, size: 18),
                    ),
                  ),
                ),
                SizedBox(height: 12 * h),
                Text(
                  "Confirm Details",
                  style: TextStyle(color: AppColors.primaryColor, fontSize: 22 * w, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 14 * h),

                // Transfer Card
                Container(
                  height: 300,
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("You’re sending", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          RichText(
                            text: TextSpan(
                              text: '$currencySymbol ',
                              style: const TextStyle(color: Colors.grey, fontSize: 18, fontWeight: FontWeight.w700),
                              children: [
                                TextSpan(
                                  text: amount.toStringAsFixed(0),
                                  style: TextStyle(color: amount == 0 ? Colors.grey : AppColors.primaryColor, fontSize: 32, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: _selectCountry,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(50),
                                border: Border.all(color: Colors.grey.shade300, width: 1),
                              ),
                              child: Row(
                                children: [
                                  Text(selectedCountry!.flagEmoji, style: const TextStyle(fontSize: 18)),
                                  const SizedBox(width: 6),
                                  Text('${selectedCountry!.countryCode} ($currencyCode)', style: const TextStyle(color: Colors.black54, fontSize: 13, fontWeight: FontWeight.w500)),
                                  const Icon(Icons.arrow_drop_down, color: Colors.grey),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text("Receiver", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 11, color: AppColors.primaryColor)),
                      const SizedBox(height: 6),
                      Container(
                        height: 64 * h,
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: selectedReceiver,
                            isExpanded: true,
                            items: [],
                            onChanged: null,
                            hint: Text(selectedReceiver ?? "Select Receiver"),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text("Purpose of Payment", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.primaryColor)),
                      const SizedBox(height: 6),
                      // Purpose Dropdown with white background
                      Container(
                        height: 50,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade400),
                          color: Colors.white, // ✅ White background
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: selectedPurpose,
                            hint: const Text("Select Purpose"),
                            isExpanded: true,
                            items: paymentPurposes.map((purpose) => DropdownMenuItem<String>(
                              value: purpose,
                              child: Text(purpose, style: const TextStyle(fontSize: 13, color: Colors.black87)),
                            )).toList(),
                            onChanged: (value) => setState(() => selectedPurpose = value),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bottom Curve + Confirm Button
          Align(
            alignment: Alignment.bottomCenter,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 250,
                  decoration: const BoxDecoration(
                    color: Color(0xFFf3e6d5),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(180)),
                  ),
                ),
                Positioned(
                  top: 120,
                  left: 28,
                  right: 28,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FingerprintPayment(
                            amount: amount,
                            currencySymbol: currencySymbol,
                            currencyCode: currencyCode,
                            selectedCountry: selectedCountry,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text("Confirm", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}