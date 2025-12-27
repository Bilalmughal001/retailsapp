import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import '../loan_request/loanRequest.dart';

class Collection extends StatefulWidget {
  const Collection({super.key});

  @override
  State<Collection> createState() => _CollectionState();
}

class _CollectionState extends State<Collection> {
  String selectedExport = '';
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
            bottom: -bottomCircleSize * 0.0,
            left: -bottomCircleSize * 0.4,
            child: _buildCircle(bottomCircleSize, AppColors.screencolor1),
          ),

          /// ✅ Scrollable Main Content
          SafeArea(
            child: SingleChildScrollView(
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
                  SizedBox(height: height * 0.01),

                  /// 🏦 Title
                  Text(
                    'Collection',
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

                  /// 📊 Stat Cards
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          "Total Collections Today",
                          "\$156,000",
                          "+12%",
                        ),
                      ),
                      SizedBox(width: width * 0.03),
                      Expanded(
                        child: _buildStatCard(
                          "Pending Reconciliations",
                          "3",
                          "This month",
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.02),

                  /// 📁 Export Buttons
                  Wrap(
                    spacing: width * 0.03,
                    runSpacing: height * 0.01,
                    children: [
                      _buildSelectableButton("CSV", AppImages.upload),
                      _buildSelectableButton("PDF", AppImages.upload),
                      _buildSelectableButton("Send To Treasury", AppImages.back,
                          width: width * 0.35),
                    ],
                  ),
                  SizedBox(height: height * 0.03),

                  /// 🕓 Header
                  Row(
                    children: [
                      Text(
                        "Collection History",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        height: width * 0.07,
                        width: width * 0.07,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: AppColors.primaryColor,
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(width * 0.015),
                          child: Image.asset(
                            AppImages.set,
                            height: width * 0.03,
                            width: width * 0.03,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.015),

                  /// 🔍 Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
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
                  SizedBox(height: height * 0.02),

                  /// 📅 Filter Buttons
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
                  SizedBox(height: height * 0.01),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "7 Results",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: width * 0.035,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.02),

                  /// ✅ Collection Items
                  _buildCollectionItem(
                    id: "COL-20250001234",
                    type: "Bank Transfer",
                    company: "ABC Corporation Ltd",
                    amount: "\$1.25k",
                    status: "Completed",
                    statusColor: Colors.green,
                    date: "2025-01-15",
                  ),
                  SizedBox(height: height * 0.015),
                  _buildCollectionItem(
                    id: "COL-20250001235",
                    type: "Pending",
                    company: "XYZ School Ltd",
                    amount: "\$1.25k",
                    status: "Pending",
                    statusColor: Colors.orange,
                    date: "2025-01-15",
                  ),
                  SizedBox(height: height * 0.015),
                  _buildCollectionItem(
                    id: "COL-20250001236",
                    type: "Bank Transfer",
                    company: "BBC Corporation Ltd",
                    amount: "\$1.25k",
                    status: "Completed",
                    statusColor: Colors.green,
                    date: "2025-01-15",
                  ),
                  SizedBox(height: height * 0.1),
                ],
              ),
            ),
          ),

          /// ➕ Floating Add Button
          Positioned(
            bottom: height * 0.05,
            right: width * 0.05,
            child: GestureDetector(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const LoanRequest()));
              },
              child: Container(
                width: width * 0.15,
                height: width * 0.15,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.brown,
                ),
                child: Icon(
                  Icons.add,
                  color: Colors.white,
                  size: width * 0.07,
                ),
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
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(AppImages.cardb),
          fit: BoxFit.fill,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text(amount,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w600)),
          Text(subtitle,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w400)),
        ],
      ),
    );
  }

  /// ✅ Export Buttons
  Widget _buildSelectableButton(String text, String icon, {double? width}) {
    final isSelected = selectedExport == text;
    return GestureDetector(
      onTap: () {
        setState(() => selectedExport = text);
      },
      child: Container(
        height: 34,
        width: width ?? 90,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? AppColors.primaryColor : Colors.transparent,
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              icon,
              height: 13,
              width: 13,
              color: isSelected ? Colors.white : Colors.black54,
            ),
            const SizedBox(width: 5),
            Text(
              text,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black54,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ✅ Filter Buttons
  Widget _buildFilterButton(String text) {
    final isSelected = selectedFilter == text;
    return GestureDetector(
      onTap: () {
        setState(() => selectedFilter = text);
      },
      child: Container(
        height: 34,
        width: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? AppColors.primaryColor : Colors.transparent,
          border: Border.all(color: Colors.grey.shade400),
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

  /// ✅ Collection Item Card
  Widget _buildCollectionItem({
    required String id,
    required String type,
    required String company,
    required String amount,
    required String status,
    required Color statusColor,
    required String date,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildRow("Collection ID", id),
              const SizedBox(height: 6),
              _buildRow("Type", type),
              const SizedBox(height: 6),
              _buildRow("Company", company),
              const SizedBox(height: 6),
              _buildRow("Amount", amount),
              const SizedBox(height: 6),
              _buildRow("Date", date),
              const SizedBox(height: 6),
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
            ],
          ),
        );
      },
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
          child: Text(value,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }
}
