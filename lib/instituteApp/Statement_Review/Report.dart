import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import 'package:flutter/cupertino.dart';

import '../csv_review_execute/review_execute_csv.dart';

class Report extends StatefulWidget {
  const Report({super.key});

  @override
  State<Report> createState() => _ReportState();
}

class _ReportState extends State<Report> {
  // Dropdown values
  String? selectedAccountType;
  String? selectedCurrency;
  String? selectedDate;

  // Dropdown options
  final List<String> accountTypes = ['Savings', 'Current', 'Business'];
  final List<String> currencies = ['PKR', 'USD', 'EUR'];
  final List<String> dates = ['Last 7 Days', 'Last 30 Days', 'This Year'];

  // For the filter row (like Statement screen)
  String selectedFilter = '7 days';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    final topCircleSize = width * 0.7;
    final bottomCircleSize = width * 1.3;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: Stack(
        children: [
          /// ✅ Background Circles
          Positioned(
            top: height * 0.05,
            right: -topCircleSize * 0.5,
            child: _buildCircle(topCircleSize, AppColors.screencolor1),
          ),
          Positioned(
            bottom: -bottomCircleSize * 0.1,
            left: -bottomCircleSize * 0.4,
            child: _buildCircle(bottomCircleSize, AppColors.screencolor1),
          ),

          /// ✅ Main Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔹 Header Row
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            height: height * 0.06,
                            width: width * 0.12,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: AppColors.primaryColor,
                                width: 1.5,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(left: width * 0.02),
                              child: Icon(
                                Icons.arrow_back_ios,
                                color: AppColors.primaryColor,
                                size: width * 0.045,
                              ),
                            ),
                          ),
                        ),
                        const Spacer(),
                        Container(
                          height: height * 0.06,
                          width: width * 0.12,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.primaryColor,
                              width: 1.5,
                            ),
                          ),
                          child: Icon(
                            Icons.info_outline,
                            color: AppColors.primaryColor,
                            size: width * 0.055,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: height * 0.02),

                  /// 🔹 Title
                  const Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Text(
                      'Generate New\nReport',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.03),

                  /// 🔹 White Container
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(16),
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildDropdownField(
                              label: "Account Type",
                              value: selectedAccountType,
                              items: accountTypes,
                              hint: "Select your account",
                              onChanged: (val) {
                                setState(() {
                                  selectedAccountType = val;
                                });
                              },
                            ),
                            const SizedBox(height: 20),

                            _buildDropdownField(
                              label: "Currency Selector",
                              value: selectedCurrency,
                              items: currencies,
                              hint: "Select your currency",
                              onChanged: (val) {
                                setState(() {
                                  selectedCurrency = val;
                                });
                              },
                            ),
                            const SizedBox(height: 20),

                            _buildDropdownField(
                              label: "Date",
                              value: selectedDate,
                              items: dates,
                              hint: "Select your date",
                              onChanged: (val) {
                                setState(() {
                                  selectedDate = val;
                                });
                              },
                            ),

                            SizedBox(height: 20),

                            /// 🔹 Frequency Chips Label
                            const Text(
                              "Frequency Chips",
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                            ),

                            SizedBox(height: 15),

                            /// 📅 Days Filter Row (same as Statement screen)
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  _buildFilterButton("7 days"),
                                  SizedBox(width: width * 0.02),
                                  _buildFilterButton("15 days"),
                                  SizedBox(width: width * 0.02),
                                  _buildFilterButton("30 days"),
                                  SizedBox(width: width * 0.02),
                                  _buildFilterButton("this year"),
                                ],
                              ),
                            ),
                            SizedBox(height: 120,),
                            Row(
                              children: [
                                Container(
                                  height: 50,
                                  width: 170,
                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(12),
                                      color: Colors.transparent,
                                      border: Border.all(color: AppColors.primaryColor)
                                  ),
                                  child: Center(
                                    child: Text("Cancel",style: TextStyle(color: AppColors.primaryColor),),
                                  ),
                                ),
                                Spacer(),
                                 Container( height: 50,
                                    width: 170,
                                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12),
                                        color: AppColors.primaryColor,
                                        border: Border.all(color: AppColors.primaryColor)
                                    ),
                                    child: Center(
                                      child: Text("Generate statement",style: TextStyle(color: Colors.white),),
                                    ),
                                  ),
                              ],
                            ),

                            SizedBox(height: height * 0.03),
                          ],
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
    );
  }

  /// ✅ Dropdown Field Builder
  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required String hint,
    required void Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.primaryColor,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),

        /// 🧱 Custom Dropdown Field Look
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.grey.shade200, // ✅ Light grey background
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              dropdownColor: Colors.white, // ✅ White dropdown list
              isExpanded: true,
              value: value,
              hint: Text(
                hint,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
              icon: const Icon(
                CupertinoIcons.chevron_down,
                color: AppColors.primaryColor,
              ),
              items: items
                  .map((item) => DropdownMenuItem(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 14,
                  ),
                ),
              ))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  /// ✅ Filter Button (same as Statement screen)
  Widget _buildFilterButton(String text) {
    final isSelected = selectedFilter == text;
    return GestureDetector(
      onTap: () => setState(() => selectedFilter = text),
      child: Container(
        height: 34,
        width: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? AppColors.primaryColor : Colors.transparent,
          border: Border.all(color: Colors.grey.shade400),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: AppColors.primaryColor.withOpacity(0.25),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ]
              : [],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black54,
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }

  /// ✅ Background Circle Builder
  Widget _buildCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
      child: Center(
        child: Container(
          width: size * 0.6,
          height: size * 0.6,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.screencolor,
          ),
        ),
      ),
    );
  }
}
