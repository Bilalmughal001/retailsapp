import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import 'loan_detail.dart';

class LoanRequest extends StatefulWidget {
  const LoanRequest({super.key});

  @override
  State<LoanRequest> createState() => _LoanRequestState();
}

class _LoanRequestState extends State<LoanRequest> {
  String selectedExport = '';
  String selectedFilter = '7 days';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    final scale = width / 390; // ✅ base scale for responsiveness

    final topCircleSize = width * 0.7;
    final bottomCircleSize = width * 1.3;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: Stack(
        children: [
          // ✅ Background Circles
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

          // ✅ Foreground Content
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: 20 * scale,
                vertical: 25 * scale,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Back Button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 48 * scale,
                      width: 46 * scale,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12 * scale),
                        border: Border.all(
                          color: AppColors.primaryColor,
                          width: 1.5,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(left: 10 * scale),
                        child: Icon(
                          Icons.arrow_back_ios,
                          size: 20 * scale,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 6 * scale),

                  // 🔹 Title
                  Text(
                    'Loan Request',
                    style: TextStyle(
                      fontSize: 25 * scale,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Text(
                    'View all your loan requests here',
                    style: TextStyle(
                      fontSize: 14 * scale,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  SizedBox(height: 20 * scale),

                  // 🔹 Stat Cards
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          "Total Collections Today",
                          "\$156,000",
                          "+12%",
                          scale,
                        ),
                      ),
                      SizedBox(width: 12 * scale),
                      Expanded(
                        child: _buildStatCard(
                          "Pending Reconciliations",
                          "3",
                          "This month",
                          scale,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20 * scale),

                  // 🔹 Header Row
                  Row(
                    children: [
                      Text(
                        "Loan Request History",
                        style: TextStyle(
                          fontSize: 16 * scale,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        height: 25 * scale,
                        width: 25 * scale,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6 * scale),
                          color: AppColors.primaryColor,
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(6.0 * scale),
                          child: Image.asset(
                            AppImages.set,
                            height: 6 * scale,
                            width: 6 * scale,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10 * scale),

                  // 🔹 Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30 * scale),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search loan requests...',
                        hintStyle: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14 * scale,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.grey,
                          size: 22 * scale,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 12 * scale,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20 * scale),

                  // 🔹 Filters
                  Wrap(
                    spacing: 10 * scale,
                    runSpacing: 10 * scale,
                    children: [
                      _buildFilterButton("7 days", scale),
                      _buildFilterButton("15 days", scale),
                      _buildFilterButton("30 days", scale),
                      _buildFilterButton("this year", scale),
                    ],
                  ),
                  SizedBox(height: 15 * scale),

                  // 🔹 Export Buttons
                  Row(
                    children: [
                      _buildSelectableButton("CSV", AppImages.upload, scale),
                      SizedBox(width: 20 * scale),
                      _buildSelectableButton("PDF", AppImages.upload, scale),
                    ],
                  ),
                  SizedBox(height: 10 * scale),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "3 Results",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 13 * scale,
                      ),
                    ),
                  ),
                  SizedBox(height: 20 * scale),

                  // 🔹 Loan Items
                  _buildCollectionItem(
                    applicant: "John Dae",
                    amount: "\$1.25k",
                    loanType: "Education",
                    reqDate: "10-11-25",
                    status: "Success",
                    statusColor: Colors.green,
                    scale: scale,
                  ),
                  SizedBox(height: 12 * scale),
                  _buildCollectionItem(
                    applicant: "Ali Ahmed",
                    amount: "\$2.10k",
                    loanType: "Business",
                    reqDate: "12-11-25",
                    status: "Pending",
                    statusColor: Colors.orange,
                    scale: scale,
                  ),
                  SizedBox(height: 12 * scale),
                  _buildCollectionItem(
                    applicant: "Sara Khan",
                    amount: "\$950",
                    loanType: "Medical",
                    reqDate: "15-11-25",
                    status: "Failed",
                    statusColor: Colors.red,
                    scale: scale,
                  ),
                  SizedBox(height: 30 * scale),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Background Circle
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

  // 🔹 Stat Card
  Widget _buildStatCard(
      String title, String amount, String subtitle, double scale) {
    return Container(
      height: 170 * scale,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20 * scale),
        image: DecorationImage(
          image: AssetImage(AppImages.cardb),
          fit: BoxFit.fill,
        ),
      ),
      padding: EdgeInsets.all(16 * scale),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 10 * scale,
                  fontWeight: FontWeight.w700)),
          SizedBox(height: 8 * scale),
          Text(amount,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 22 * scale,
                  fontWeight: FontWeight.w600)),
          Text(subtitle,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 16 * scale,
                  fontWeight: FontWeight.w400)),
        ],
      ),
    );
  }

  // 🔹 Filter Button
  Widget _buildFilterButton(String text, double scale) {
    final isSelected = selectedFilter == text;
    return GestureDetector(
      onTap: () => setState(() => selectedFilter = text),
      child: Container(
        height: 34 * scale,
        width: 75 * scale,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12 * scale),
          color: isSelected ? AppColors.primaryColor : Colors.transparent,
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12 * scale,
              color: isSelected ? Colors.white : Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Export Button
  Widget _buildSelectableButton(String text, String icon, double scale) {
    final isSelected = selectedExport == text;
    return GestureDetector(
      onTap: () => setState(() => selectedExport = text),
      child: Container(
        height: 34 * scale,
        width: 80 * scale,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12 * scale),
          color: isSelected ? AppColors.primaryColor : Colors.transparent,
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              icon,
              height: 13 * scale,
              width: 13 * scale,
              color: isSelected ? Colors.white : Colors.black54,
            ),
            SizedBox(width: 5 * scale),
            Text(
              text,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black54,
                fontWeight: FontWeight.w500,
                fontSize: 12 * scale,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Loan Item
  Widget _buildCollectionItem({
    required String applicant,
    required String amount,
    required String loanType,
    required String reqDate,
    required String status,
    required Color statusColor,
    required double scale,
  }) {
    return Container(
      padding: EdgeInsets.all(16 * scale),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16 * scale),
      ),
      child: Column(
        children: [
          _buildDetailRow("Applicant", applicant, scale),
          SizedBox(height: 8 * scale),
          _buildDetailRow("Amount", amount, scale),
          SizedBox(height: 8 * scale),
          _buildDetailRow("Loan Type", loanType, scale),
          SizedBox(height: 8 * scale),
          _buildDetailRow("Req. Date", reqDate, scale),
          SizedBox(height: 8 * scale),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Status",
                style: TextStyle(
                  fontSize: 14 * scale,
                  color: Colors.black54,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: 12 * scale, vertical: 4 * scale),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20 * scale),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12 * scale,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 5,),
          GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>LoanDetail()));
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text("View Detail",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500, decoration: TextDecoration.underline,),),
                Icon(Icons.arrow_forward_ios,size: 12,)
              ],
            ),
          )
        ],
      ),
    );
  }

  // 🔹 Detail Row
  Widget _buildDetailRow(String title, String value, double scale) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14 * scale,
            color: Colors.black54,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14 * scale,
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
