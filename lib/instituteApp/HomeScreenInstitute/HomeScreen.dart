import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/Statement_Review/Statement.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import '../CVS_UPload/quick_cvs_upload.dart';
import '../Setting_screens/Setting.dart';
import 'collection.dart';

class HomeScreenInstitute extends StatefulWidget {
  const HomeScreenInstitute({super.key});

  @override
  _HomeScreenInstituteState createState() => _HomeScreenInstituteState();
}

class _HomeScreenInstituteState extends State<HomeScreenInstitute> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;
    final topCircleSize = size.width * 0.7;
    final bottomCircleSize = size.width * 1.3;
    final containerWidth = (size.width - (isTablet ? 80 : 50)) / 2;

    double scale(double value) => value * (isTablet ? 1.4 : size.width / 400);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.screencolor,
      drawer: _buildDrawer(size, context, scale),
      body: Stack(
        children: [
          // 🔵 Background Circles
          Positioned(
            top: size.height * 0.05,
            right: -topCircleSize * 0.5,
            child: _buildCircle(topCircleSize, AppColors.screencolor1),
          ),
          Positioned(
            bottom: -bottomCircleSize * 0.1,
            left: -bottomCircleSize * 0.3,
            child: _buildCircle(bottomCircleSize, AppColors.screencolor1),
          ),

          // 🟢 Foreground Content
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: scale(20),
                vertical: scale(25),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Top Menu Bar
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => _scaffoldKey.currentState?.openDrawer(),
                        child: _buildIcon(Icons.menu, scale),
                      ),
                      const Spacer(),
                      _buildIcon(Icons.notifications_outlined, scale),
                      SizedBox(width: scale(10)),
                      _buildIcon(Icons.search, scale),
                    ],
                  ),
                  SizedBox(height: scale(6)),

                  // 🔹 Title
                  Text(
                    'Institute Dashboard',
                    style: TextStyle(
                      fontSize: scale(25),
                      fontWeight: FontWeight.w700,
                      color: AppColors.text1,
                    ),
                  ),
                  Text(
                    'Settlements | Payouts | Reconciliation',
                    style: TextStyle(
                      fontSize: scale(14),
                      fontWeight: FontWeight.w500,
                      color: AppColors.text1,
                    ),
                  ),
                  SizedBox(height: scale(20)),

                  // 🔹 Stats Section
                  Row(
                    children: [
                      _buildDataContainer(containerWidth, AppImages.c1, scale),
                      SizedBox(width: scale(10)),
                      _buildDataContainer(containerWidth, AppImages.c2, scale),
                    ],
                  ),
                  SizedBox(height: scale(10)),
                  Row(
                    children: [
                      _buildDataContainer(containerWidth, AppImages.c3, scale),
                      SizedBox(width: scale(10)),
                      _buildDataContainer(containerWidth, AppImages.c4, scale),
                    ],
                  ),
                  SizedBox(height: scale(20)),

                  // 🔹 Quick Action Header
                  Text(
                    'Quick Action',
                    style: TextStyle(
                      fontSize: scale(18),
                      fontWeight: FontWeight.w700,
                      color: AppColors.text1,
                    ),
                  ),
                  SizedBox(height: scale(10)),

                  // 🔹 Recent Collections
                  _buildRecentCollections(size, scale),
                  SizedBox(height: scale(10)),

                  Align(
                    alignment: Alignment.centerRight,
                    child: _buildButton(
                      label: "Add New Collection",
                      color: AppColors.primaryColor,
                      textColor: Colors.white,
                      scale: scale,
                    ),
                  ),
                  SizedBox(height: scale(15)),

                  // 🔹 Pending Reconciliations
                  _buildPendingReconciliations(size, scale),
                  SizedBox(height: scale(10)),

                  Align(
                    alignment: Alignment.centerRight,
                    child: _buildButton(
                      label: "Disbursement",
                      color: Colors.transparent,
                      textColor: AppColors.primaryColor,
                      borderColor: AppColors.primaryColor,
                      scale: scale,
                    ),
                  ),
                  SizedBox(height: scale(25)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🟦 Fixed Circle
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

  // 🟩 Drawer
  Drawer _buildDrawer(Size size, BuildContext context, double Function(double) scale) {
    return Drawer(
      backgroundColor: AppColors.primaryColor,
      width: size.width * 0.8,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: scale(8), top: scale(25)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.close, color: Colors.white),
                  SizedBox(width: scale(30)),
                  Image.asset(AppImages.logo, height: scale(37), width: scale(137)),
                ],
              ),
              SizedBox(height: scale(30)),
              _buildDrawerItem(AppImages.dashboard, "Dashboard", () {
                Navigator.pop(context);
              }, scale),
              _buildDrawerItem(AppImages.collection, "Collections", () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Collection()),
                );
              }, scale),
              _buildDrawerItem(AppImages.disbur, "Disbursements", () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>QuickCVSUpload()));
              }, scale),
              _buildDrawerItem(AppImages.scan, "Verify Receipt / QR", () {}, scale),
              _buildDrawerItem(AppImages.report, "Reports and Statements", () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> Statement()));
              }, scale),
              _buildDrawerItemIcon(Icons.settings_outlined, "Settings", () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Setting()));
              }, scale),
            ],
          ),
        ),
      ),
    );
  }

  // 🟧 Drawer Item
  ListTile _buildDrawerItem(
      String image, String title, VoidCallback onTap, double Function(double) scale) {
    return ListTile(
      leading: Image.asset(image, height: scale(18), width: scale(18)),
      title: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: scale(18),
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }

  ListTile _buildDrawerItemIcon(
      IconData icon, String title, VoidCallback onTap, double Function(double) scale) {
    return ListTile(
      leading: Icon(icon, color: Colors.white, size: scale(20)),
      title: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: scale(18),
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }

  // 🟨 Top Icon
  Widget _buildIcon(IconData icon, double Function(double) scale) {
    return Container(
      height: scale(48),
      width: scale(46),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(scale(12)),
        border: Border.all(color: AppColors.primaryColor, width: 1.5),
      ),
      child: Icon(icon, color: AppColors.primaryColor, size: scale(22)),
    );
  }

  // 🟪 Data Card
  Widget _buildDataContainer(double width, String imagePath, double Function(double) scale) {
    return Container(
      height: scale(90),
      width: width,
      decoration: BoxDecoration(
        color: const Color(0xFFF9F7F4),
        borderRadius: BorderRadius.circular(scale(20)),
        border: Border.all(color: Colors.grey.shade400, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: scale(8),
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: scale(12)),
        child: Row(
          children: [
            Container(
              height: scale(35),
              width: scale(35),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(scale(12)),
              ),
              child: Padding(
                padding: EdgeInsets.all(scale(8)),
                child: Image.asset(imagePath, color: const Color(0xFF9E7956)),
              ),
            ),
            SizedBox(width: scale(10)),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Last 30 Days",
                      style: TextStyle(color: Colors.grey, fontSize: scale(10))),
                  Text("Local Currency",
                      style: TextStyle(color: Colors.grey, fontSize: scale(12))),
                  Text("€18.56k",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: scale(18),
                          fontWeight: FontWeight.w800)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🟫 Recent Collections
  Widget _buildRecentCollections(Size size, double Function(double) scale) {
    return Container(
      width: size.width - scale(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(scale(16)),
        border: Border.all(color: Colors.grey.shade400, width: 1),
      ),
      padding: EdgeInsets.all(scale(12)),
      child: Column(
        children: [
          Row(
            children: [
              Text("Recent Collections",
                  style: TextStyle(fontSize: scale(15), fontWeight: FontWeight.w600)),
              const Spacer(),
              Text("View all",
                  style: TextStyle(color: AppColors.text1, fontSize: scale(10))),
            ],
          ),
          const Divider(),
          SizedBox(height: scale(10)),
          _buildQuickActionItem("Tax Payment - Corp A", "\$1.25k", "Sep 25, 2025", scale),
          SizedBox(height: scale(10)),
          _buildQuickActionItem("License Fee - Business B", "\$32k", "Oct 05, 2025", scale),
          SizedBox(height: scale(10)),
          _buildQuickActionItem("Fine Payment - Entity C", "\$1.25k", "Oct 18, 2025", scale),
        ],
      ),
    );
  }

  Widget _buildQuickActionItem(
      String title, String amount, String date, double Function(double) scale) {
    return Container(
      height: scale(60),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400, width: 1),
        borderRadius: BorderRadius.circular(scale(12)),
      ),
      padding: EdgeInsets.symmetric(horizontal: scale(8), vertical: scale(6)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(title,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: scale(12))),
              const Spacer(),
              Text(amount,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: scale(16))),
            ],
          ),
          Row(
            children: [
              Text(date, style: TextStyle(fontSize: scale(10), color: Colors.grey)),
              const Spacer(),
              Container(
                height: scale(18),
                width: scale(76),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(scale(4)),
                ),
                child: Center(
                  child: Text("Completed",
                      style: TextStyle(color: Colors.green, fontSize: scale(10))),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 🟥 Pending Reconciliation
  Widget _buildPendingReconciliations(Size size, double Function(double) scale) {
    return Container(
      width: size.width - scale(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(scale(16)),
        border: Border.all(color: Colors.grey.shade400, width: 1),
      ),
      padding: EdgeInsets.all(scale(12)),
      child: Column(
        children: [
          Row(
            children: [
              Text("Pending Reconciliations",
                  style: TextStyle(fontSize: scale(15), fontWeight: FontWeight.w600)),
              const Spacer(),
              Text("View all",
                  style: TextStyle(color: AppColors.text1, fontSize: scale(10))),
            ],
          ),
          const Divider(),
          SizedBox(height: scale(10)),
          _buildPendingItem("Bank Transaction Mismatch", "\$2.5k", scale),
          SizedBox(height: scale(10)),
          _buildPendingItem("Bank Transaction Mismatch", "\$1.8k", scale),
          SizedBox(height: scale(10)),
          _buildPendingItem("Bank Transaction Mismatch", "\$3.2k", scale),
        ],
      ),
    );
  }

  Widget _buildPendingItem(
      String title, String amount, double Function(double) scale) {
    return Container(
      height: scale(60),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400, width: 1),
        borderRadius: BorderRadius.circular(scale(12)),
      ),
      padding: EdgeInsets.symmetric(horizontal: scale(8), vertical: scale(4)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(title,
                    style:
                    TextStyle(fontWeight: FontWeight.w600, fontSize: scale(12))),
              ),
              Text("2 days ago",
                  style: TextStyle(color: Colors.grey, fontSize: scale(11))),
            ],
          ),
          Text(amount, style: TextStyle(color: Colors.grey, fontSize: scale(12))),
        ],
      ),
    );
  }

  // 🟦 Reusable Button
  Widget _buildButton({
    required String label,
    required Color color,
    required Color textColor,
    Color? borderColor,
    required double Function(double) scale,
  }) {
    return Container(
      height: scale(40),
      width: scale(160),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(scale(8)),
        border: borderColor != null
            ? Border.all(color: borderColor, width: 1)
            : null,
      ),
      child: Center(
        child: Text(label, style: TextStyle(color: textColor, fontSize: scale(13))),
      ),
    );
  }
}
