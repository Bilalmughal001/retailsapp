import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/Statement_Review/Report.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import 'package:flutter/cupertino.dart';


class Statement extends StatefulWidget {
  const Statement({super.key});

  @override
  State<Statement> createState() => _StatementState();
}

class _StatementState extends State<Statement> {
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

          /// ✅ Scrollable Main Content
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
                vertical: height * 0.03,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔙 Back Button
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
                  SizedBox(height: height * 0.015),

                  /// 🏦 Title
                  Text(
                    'Statement',
                    style: TextStyle(
                      fontSize: width * 0.065,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Text(
                    'View all your collection here',
                    style: TextStyle(
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  SizedBox(height: height * 0.025),

                  /// 📊 Stat Card
                  _buildStatCard("Total Reports", "This Month: 12", ""),
                  SizedBox(height: height * 0.015),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: 50,
                        width: width * 0.45,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryColor.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Icon(CupertinoIcons.square_arrow_up, color: Colors.white),
                              SizedBox(width: 3,),
                              const Text(
                                "Generate Report",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.03),

                  /// 🔍 Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search collection...',
                        hintStyle: TextStyle(
                          color: Colors.grey[600],
                          fontSize: width * 0.035,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.grey,
                          size: width * 0.06,
                        ),
                        border: InputBorder.none,
                        contentPadding:
                        EdgeInsets.symmetric(vertical: height * 0.015),
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.025),

                  /// 📅 Filter Buttons Row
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
                  SizedBox(height: height * 0.1),

                  /// ✅ Collection Items
                  _buildCollectionItem(
                    id: "1–7 Oct 2025",
                    type: "Wallet USD",
                    status: "Generated",
                    statusColor: Colors.green,
                  ),
                  SizedBox(height: height * 0.015),
                  _buildCollectionItem(
                    id: "8–14 Oct 2025",
                    type: "Wallet USD",
                    status: "Generated",
                    statusColor: Colors.green,
                  ),
                  SizedBox(height: height * 0.015),
                  _buildCollectionItem(
                    id: "15–21 Oct 2025",
                    type: "Wallet USD",
                    status: "Completed",
                    statusColor: Colors.green,
                  ),
                  SizedBox(height: height * 0.05),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ✅ Background Circle
  Widget _buildCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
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

  /// ✅ Stat Card
  Widget _buildStatCard(String title, String amount, String subtitle) {
    return Container(
      height: 160,
      width: 500,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(AppImages.cardb),
          fit: BoxFit.fill,
        ),
      ),
      padding: const EdgeInsets.only(left: 35, right: 18, top: 20, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            amount,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          if (subtitle.isNotEmpty)
            Text(
              subtitle,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
        ],
      ),
    );
  }

  /// ✅ Filter Buttons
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

  /// ✅ Collection Item (CSV + PDF + View)
  Widget _buildCollectionItem({
    required String id,
    required String type,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRow("Period", id),
          const SizedBox(height: 6),
          _buildRow("Account", type),
          const SizedBox(height: 6),

          /// Status Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Status",
                style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    fontWeight: FontWeight.w500),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// CSV, PDF & View Row
          Row(
            children: [
              _fileButton("CSV"),
              const SizedBox(width: 12),
              _fileButton("PDF"),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> Report()));
                },
                child: Row(
                  children: const [
                    Text(
                      "View",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_forward_ios,
                        size: 14,
                        color: AppColors.primaryColor
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ✅ Custom Upload Button (Replaces icons)
  Widget _fileButton(String label) {
    return Container(
      height: 35,
      width: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            AppImages.upload, // ✅ your upload image path
            height: 16,
            width: 16,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
                fontWeight: FontWeight.w500)),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
