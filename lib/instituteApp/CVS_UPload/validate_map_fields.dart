import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/CVS_UPload/review_execute_CSV_payout.dart';
import '../AppColors/Colours.dart';
import '../HomeScreenInstitute/backgrounddecoration.dart';

class ValidateMapField extends StatefulWidget {
  const ValidateMapField({super.key});

  @override
  State<ValidateMapField> createState() => _ValidateMapFieldState();
}

class _ValidateMapFieldState extends State<ValidateMapField> {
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
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20 * scale,
                vertical: 20 * scale,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back Arrow
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.all(12 * scale),
                    icon: Icon(
                      Icons.arrow_back,
                      size: 28 * scale,
                      color: AppColors.primaryColor,
                    ),
                    style: IconButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12 * scale),
                        side: const BorderSide(
                          color: AppColors.primaryColor,
                          width: 1.5,
                        ),
                      ),
                      backgroundColor: Colors.transparent,
                      minimumSize: Size(44 * scale, 44 * scale),
                    ),
                  ),
                  SizedBox(height: 10 * scale),

                  // Title
                  Text(
                    'Validate & Map Fields',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 20 * scale,
                    ),
                  ),
                  SizedBox(height: 10 * scale),

                  // Wallet Balance Card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16 * scale),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12 * scale),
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

                  // Upload Mapping Area
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20 * scale),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12 * scale),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header Row
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Your CSV Headers",
                                  style: TextStyle(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16 * scale,
                                  ),
                                ),
                                SizedBox(width: 20 * scale),
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.all(10 * scale),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.1),
                                          blurRadius: 6,
                                          offset: const Offset(2, 3),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Icon(
                                          Icons.warning_amber_rounded,
                                          color: Colors.orange,
                                          size: 22 * scale,
                                        ),
                                        SizedBox(width: 8 * scale),
                                        Expanded(
                                          child: RichText(
                                            text: TextSpan(
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 13 * scale,
                                              ),
                                              children: [
                                                TextSpan(
                                                  text: '2 minor validation warnings\n',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 11 * scale,
                                                  ),
                                                ),
                                                const TextSpan(
                                                  text: 'Please Review',
                                                  style: TextStyle(fontWeight: FontWeight.bold),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20 * scale),

                            // Mapping Rows
                            _buildMappingRow("Employee ID", "Recipient ID (Required)", scale),
                            SizedBox(height: 20 * scale),
                            _buildMappingRow("Fullme", "Recipient Name (Required)", scale),
                            SizedBox(height: 20 * scale),
                            _buildMappingRow("Bankukat", "Recipient Name (Required)", scale),
                            SizedBox(height: 20 * scale),
                            _buildMappingRow("Backukat", "Bank Account Number (Required)", scale),
                            SizedBox(height: 20 * scale),
                            _buildMappingRow("Amount USD", "Payout Amount (Required)", scale),
                            SizedBox(height: 20 * scale),

                            // --- Data Preview Section ---
                            Text(
                              "Data Preview",
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w700,
                                fontSize: 16 * scale,
                              ),
                            ),
                            SizedBox(height: 10 * scale),

                            // ✅ Floating Header Table
                            LayoutBuilder(
                              builder: (context, constraints) {
                                return Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    // Table Container
                                    Container(
                                      width: double.infinity,
                                      margin: EdgeInsets.only(top: 24 * scale),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        border: Border.all(color: Colors.grey.shade300),
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.08),
                                            blurRadius: 6,
                                            offset: const Offset(2, 3),
                                          ),
                                        ],
                                      ),
                                      child: ConstrainedBox(
                                        constraints: BoxConstraints(maxWidth: constraints.maxWidth),
                                        child: DataTable(
                                          columnSpacing: 8 * scale,
                                          dataRowMinHeight: 40 * scale,
                                          dataRowMaxHeight: 40 * scale,
                                          headingRowHeight: 0, // hide default header
                                          dividerThickness: 1,
                                          border: TableBorder(
                                            horizontalInside: BorderSide(color: Colors.grey.shade200, width: 1),
                                            verticalInside: BorderSide(color: Colors.grey.shade300, width: 1),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          columns: [
                                            _buildHeaderColumn('EmployeeID', scale),
                                            _buildHeaderColumn('Recipient', scale),
                                            _buildHeaderColumn('Bank Account', scale),
                                            _buildHeaderColumn('Reculties', scale, numeric: true),
                                          ],
                                          rows: [
                                            _buildDataRow(['E123', 'John Doe', '1334...', '\$1500'], scale),
                                            _buildDataRow(['E124', 'Jane Smith', '5678...', '\$2000'], scale),
                                            _buildDataRow(['1', 'Bob Johnson', '9012...', '\$1800'], scale),
                                          ],
                                        ),
                                      ),
                                    ),

                                    // Floating Rounded Header Row (light grey + dark grey text)
                                    Positioned(
                                      top: 0,
                                      left: 0,
                                      right: 0,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade200, // ✅ Light grey background
                                          borderRadius: BorderRadius.circular(12),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.05),
                                              blurRadius: 4,
                                              offset: const Offset(1, 3),
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          children: [
                                            _buildFloatingHeader("EmployeeID", scale, left: true),
                                            _buildFloatingHeader("Recipient", scale),
                                            _buildFloatingHeader("Bank Account", scale),
                                            _buildFloatingHeader("Reculties", scale, right: true),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),

                            SizedBox(height: 20 * scale),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20 * scale),

                  // Proceed Button
                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.only(bottom: 10 * scale),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ReviewExecuteCsvPayout()),
                        );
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
                        "Proceed to Review",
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

  // Reusable Mapping Row
  Widget _buildMappingRow(String csvField, String appField, double scale) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IntrinsicWidth(
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 10 * scale, horizontal: 12 * scale),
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
            child: Text(
              csvField,
              style: TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w600,
                fontSize: 13 * scale,
              ),
            ),
          ),
        ),
        SizedBox(width: 15 * scale),
        Flexible(
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 10 * scale, horizontal: 12 * scale),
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    appField,
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 13 * scale,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.primaryColor,
                  size: 10 * scale,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Header Column Builder
  DataColumn _buildHeaderColumn(String text, double scale, {bool numeric = false}) {
    return DataColumn(
      numeric: numeric,
      label: Text(
        text,
        style: TextStyle(
          color: Colors.grey.shade800, // ✅ Dark grey text
          fontWeight: FontWeight.w700,
          fontSize: 11 * scale,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  // Data Row Builder
  DataRow _buildDataRow(List<String> cells, double scale) {
    return DataRow(
      cells: cells.map((text) {
        return DataCell(
          SizedBox(
            width: double.infinity,
            child: Text(
              text,
              style: TextStyle(
                fontSize: 11 * scale,
                color: Colors.grey.shade600,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        );
      }).toList(),
    );
  }

  // Floating Header (light grey + dark text)
  Widget _buildFloatingHeader(String text, double scale, {bool left = false, bool right = false}) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10 * scale, horizontal: 8 * scale),
        decoration: BoxDecoration(
          color: Colors.grey.shade200, // ✅ Light grey header background
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(left ? 12 : 0),
            topRight: Radius.circular(right ? 12 : 0),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.grey.shade800, // ✅ Dark grey text
            fontWeight: FontWeight.w700,
            fontSize: 11 * scale,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
