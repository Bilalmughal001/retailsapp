import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/csv_review_execute/validate.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import '../HomeScreenInstitute/backgrounddecoration.dart';

class DisbursementHistory extends StatefulWidget {
  const DisbursementHistory({super.key});

  @override
  State<DisbursementHistory> createState() => _DisbursementHistoryState();
}

class _DisbursementHistoryState extends State<DisbursementHistory> {
  int _selectedIndex = 2;

  void _onNavTapped(int index) {
    setState(() => _selectedIndex = index);
    switch (index) {
      case 0:
        Navigator.pushNamed(context, '/home');
        break;
      case 1:
        Navigator.pushNamed(context, '/transactions');
        break;
      case 2:
        break;
      case 3:
        Navigator.pushNamed(context, '/profile');
        break;
    }
  }

  final List<Map<String, dynamic>> disbursementData = [
    {
      "date": "16 Nov, 2023",
      "status": "Paid",
      "recipients": "52",
      "amount": "\$83,500.00",
    },
    {
      "date": "Manual Bulk",
      "status": "Scheduled",
      "recipients": "50",
      "amount": "\$82,500.00",
    },
    {
      "date": "14 Nov Bulk",
      "status": "Paid",
      "recipients": "120",
      "amount": "\$150,000.00",
    },
    {
      "date": "API",
      "status": "Paid",
      "recipients": "120",
      "amount": "\$150,000.00",
    },
    {
      "date": "Manual Bulk",
      "status": "Failed",
      "recipients": "3",
      "amount": "View Details",
    },
  ];

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Paid':
        return Colors.green.shade100;
      case 'Scheduled':
        return Colors.orange.shade100;
      case 'Failed':
        return Colors.red.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  Color _getTextColor(String status) {
    switch (status) {
      case 'Paid':
        return Colors.green.shade700;
      case 'Scheduled':
        return Colors.orange.shade700;
      case 'Failed':
        return Colors.red.shade700;
      default:
        return AppColors.primaryColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final scale = width / 390;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Stack(
          children: [
            const BackgroundDecoration(),

            /// Scrollable Content
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20 * scale, vertical: 20 * scale),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Back Arrow
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back, color: AppColors.primaryColor, size: 28 * scale),
                  ),

                  /// Title
                  Text(
                    'Disbursement\nHistory',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 26 * scale,
                    ),
                  ),
                  SizedBox(height: 20 * scale),

                  /// Wallet balance
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16 * scale),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20 * scale),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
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
                        SizedBox(height: 10 * scale),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "\$18,500.00",
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w800,
                                fontSize: 28 * scale,
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 8 * scale, horizontal: 16 * scale),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(40 * scale),
                                border: Border.all(color: AppColors.primaryColor, width: 1.5),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.add, color: AppColors.primaryColor, size: 18 * scale),
                                  SizedBox(width: 6 * scale),
                                  Text(
                                    "Top-Up",
                                    style: TextStyle(
                                      color: AppColors.primaryColor,
                                      fontSize: 14 * scale,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20 * scale),

                  /// Filters Section
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16 * scale),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16 * scale, vertical: 12 * scale),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// Filters Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  _buildFilterButton("All\nTypes"),
                                  SizedBox(width: 10 * scale),
                                  _buildFilterButton("Status:\nAll"),
                                ],
                              ),
                              _buildDownloadButton(),
                            ],
                          ),
                          const Divider(),
                          SizedBox(height: 8 * scale),

                          /// Table Header
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8 * scale),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _headerText("Date"),
                                _headerText("Status"),
                                _headerText("Recipients"),
                                _headerText("Actions"),
                              ],
                            ),
                          ),
                          SizedBox(height: 8 * scale),

                          /// Table Rows
                          Column(
                            children: disbursementData.map((item) {
                              bool isFailed = item["status"] == "Failed" && item["amount"] == "View Details";
                              return Padding(
                                padding: EdgeInsets.symmetric(vertical: 6 * scale, horizontal: 4 * scale),
                                child: Container(
                                  padding: EdgeInsets.all(10 * scale),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12 * scale),
                                    color: Colors.white,
                                    border: Border.all(color: Colors.grey.shade300),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: Text(
                                          item["date"],
                                          style: TextStyle(
                                            color: AppColors.primaryColor,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13 * scale,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 8 * scale, vertical: 4 * scale),
                                          decoration: BoxDecoration(
                                            color: _getStatusColor(item["status"]),
                                            borderRadius: BorderRadius.circular(12 * scale),
                                          ),
                                          child: Center(
                                            child: Text(
                                              item["status"],
                                              style: TextStyle(
                                                color: _getTextColor(item["status"]),
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12 * scale,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Center(
                                          child: Text(
                                            item["recipients"],
                                            style: TextStyle(
                                              color: AppColors.primaryColor,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 13 * scale,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 3,
                                        child: Align(
                                          alignment: Alignment.centerRight,
                                          child: isFailed
                                              ? GestureDetector(
                                            onTap: () {
                                              Navigator.push(context, MaterialPageRoute(builder: (context)=> Validate()));
                                            },
                                            child: Text(
                                              item["amount"],
                                              style: TextStyle(
                                                color: Colors.black,
                                                decoration: TextDecoration.underline,
                                                fontWeight: FontWeight.w700,
                                                fontSize: 13 * scale,
                                              ),
                                            ),
                                          )
                                              : Text(
                                            item["amount"],
                                            style: TextStyle(
                                              color: AppColors.primaryColor,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 13 * scale,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      /// Bottom Navigation Bar
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 10,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              _buildNavItem(AppImages.navarrow, 0),
              _buildNavItem(AppImages.navcard, 1),
              const SizedBox(width: 40),
              _buildNavItem(AppImages.navcloud, 2),
              _buildNavItem(AppImages.navprofile, 3),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        elevation: 6,
        shape: const CircleBorder(),
        onPressed: () => Navigator.pushNamed(context, '/scan'),
        child: Image.asset(AppImages.navscan, color: AppColors.text1, height: 30 * scale),
      ),
    );
  }

  Widget _buildFilterButton(String text) {
    return Container(
      height: 52,
      width: 78,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(36),
        border: Border.all(color: AppColors.text1),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppColors.primaryColor,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildDownloadButton() {
    return Container(
      height: 52,
      width: 120,
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(36),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.download, color: Colors.white, size: 20),
          SizedBox(width: 6),
          const Text(
            "Download\nCSV",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _headerText(String text) {
    return Text(
      text,
      style: TextStyle(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.bold,
        fontSize: 13,
      ),
    );
  }

  Widget _buildNavItem(String path, int index) {
    final scale = MediaQuery.of(context).size.width / 390;
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => _onNavTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(vertical: 6 * scale),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(path,
                color: isSelected ? AppColors.primaryColor : AppColors.text1, height: 25 * scale),
            if (isSelected)
              Container(
                margin: EdgeInsets.only(top: 4 * scale),
                height: 3,
                width: 30 * scale,
                color: AppColors.primaryColor,
              ),
          ],
        ),
      ),
    );
  }
}
