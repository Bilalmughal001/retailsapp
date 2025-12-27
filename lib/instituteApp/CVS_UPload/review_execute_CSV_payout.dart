import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/csv_review_execute/review_execute_csv.dart';
import '../AppColors/Colours.dart';
import '../HomeScreenInstitute/backgrounddecoration.dart';

class ReviewExecuteCsvPayout extends StatefulWidget {
  const ReviewExecuteCsvPayout({super.key});

  @override
  State<ReviewExecuteCsvPayout> createState() => _ReviewExecuteCsvPayoutState();
}

class _ReviewExecuteCsvPayoutState extends State<ReviewExecuteCsvPayout> {
  String _selectedOption = "now"; // track which radio is selected

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    final scale = width / 390;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Stack(
          children: [
            const BackgroundDecoration(),
            SingleChildScrollView( // ✅ Scrollable to avoid overflow
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: 20 * scale,
                vertical: 20 * scale,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ✅ Back Arrow
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.all(12 * scale),
                    icon: Icon(
                      Icons.arrow_back,
                      size: 28 * scale,
                      color: AppColors.primaryColor,
                    ),
                    style: IconButton.styleFrom(
                      shape: const CircleBorder(),
                      backgroundColor: Colors.transparent,
                      minimumSize: Size(44 * scale, 44 * scale),
                      elevation: 0,
                      shadowColor: Colors.transparent,
                    ),
                  ),
                  SizedBox(height: 10 * scale),

                  // ✅ Title
                  Text(
                    'Review & Execute CSV Payout',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 20 * scale,
                    ),
                  ),
                  SizedBox(height: 10 * scale),

                  // ✅ Wallet Balance
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16 * scale),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12 * scale),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 8,
                          offset: const Offset(2, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Available Wallet Balance",
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 16 * scale,
                          ),
                        ),
                        SizedBox(height: 4 * scale),
                        Text(
                          "\$25,000.00",
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 16 * scale,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20 * scale),

                  // ✅ Main Content Container (Responsive height)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20 * scale),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12 * scale),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(2, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Text(
                          "Disbursement Summary",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 10 * scale),

                        // Summary Card 1
                        Container(
                          height: 90,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 10,
                                offset: const Offset(2, 4),
                              ),
                            ],
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Payout: CSV Upload",
                                    style: TextStyle(fontWeight: FontWeight.w500)),
                                SizedBox(height: 5),
                                Text("Payout Type:",
                                    style: TextStyle(fontWeight: FontWeight.w500)),
                                SizedBox(height: 5),
                                Text("Number of Recipients: 52",
                                    style: TextStyle(fontWeight: FontWeight.w500)),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 12),

                        // Summary Card 2
                        Container(
                          height: 65,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 10,
                                offset: const Offset(2, 4),
                              ),
                            ],
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Number: 52",
                                    style: TextStyle(fontWeight: FontWeight.w500)),
                                SizedBox(height: 5),
                                Row(
                                  children: [
                                    Text("Total Payout Amount:",
                                        style: TextStyle(fontWeight: FontWeight.w500)),
                                    Spacer(),
                                    Text("\$83,5000.00",
                                        style: TextStyle(fontWeight: FontWeight.w500)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 25),

                        // ✅ Schedule Payout Section
                        Text(
                          "Schedule Payout",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 10),

                        // Pay Now Option
                        _buildRadioOption(
                          label: "Pay Now (Immediate execution)",
                          value: "now",
                        ),
                        SizedBox(height: 10),

                        // Schedule for Later Option
                        _buildRadioOption(
                          label: "Schedule for Later",
                          value: "later",
                        ),
                        SizedBox(height: 12),

                        // Date/Time Field (only visible if “later” is selected)
                        if (_selectedOption == "later")
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 14),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              "16th Nov, 2023 - 09:30 AM",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20 * scale),

                  // ✅ Proceed Button
                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.only(bottom: 10 * scale),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ReviewExecuteCSV()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12 * scale),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 16 * scale),
                        elevation: 6,
                      ),
                      child: Text(
                        "Proceed to Confirm Payout",
                        style: TextStyle(
                          fontSize: 16 * scale,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Extracted Radio Option Widget for cleaner code
  Widget _buildRadioOption({required String label, required String value}) {
    return Container(
      height: 45,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(2, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          const Spacer(),
          Radio<String>(
            value: value,
            groupValue: _selectedOption,
            activeColor: AppColors.primaryColor,
            onChanged: (val) => setState(() => _selectedOption = val!),
          ),
        ],
      ),
    );
  }
}
