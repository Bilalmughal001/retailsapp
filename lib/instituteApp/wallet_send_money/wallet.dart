import 'dart:math';
import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/wallet_send_money/send_money_wallet.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import '../Convert_confirm/Convert_Currency.dart';
import '../Link_Bank_account/link_bank_account.dart';
import '../loan_request/loan_approve.dart';

class Wallet extends StatefulWidget {
  const Wallet({super.key});

  @override
  State<Wallet> createState() => _WalletState();
}

class _WalletState extends State<Wallet> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final scale = width / 390;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Stack(
          children: [
            // 🟤 Fixed Curved Background
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: size.width,
                height: 300 * scale,
                decoration: const BoxDecoration(
                  color: Color(0xFFf3e6d5),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(180),
                  ),
                ),
              ),
            ),

            // 📜 Scrollable Foreground Content
            SingleChildScrollView(
              padding: EdgeInsets.all(16.0 * scale),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔙 Back + Notification
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          height: 38 * scale,
                          width: 38 * scale,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12 * scale),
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
                      const Spacer(),
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          height: 38 * scale,
                          width: 38 * scale,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12 * scale),
                            border: Border.all(
                              color: AppColors.primaryColor,
                              width: 2.0,
                            ),
                          ),
                          child: const Icon(
                            Icons.notifications_outlined,
                            color: AppColors.primaryColor,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30 * scale),

                  // 🟣 Title
                  Text(
                    "Wallet",
                    style: TextStyle(
                      fontSize: 30 * scale,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  SizedBox(height: 20 * scale),

                  // 💳 Wallet Cards with PageView + Indicators
                  SizedBox(
                    height: 220 * scale,
                    child: Column(
                      children: [
                        Expanded(
                          child: PageView(
                            controller: _pageController,
                            onPageChanged: (index) {
                              setState(() {
                                _currentPage = index;
                              });
                            },
                            children: [
                              _walletCard(
                                title: "Local Wallet",
                                balance: "GMD 120,399.00",
                                pending: "GMD 350.00",
                                date: "2025-09-26",
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    AppColors.primaryColor.withOpacity(0.8),
                                    AppColors.primaryColor,
                                  ],
                                ),
                              ),
                              _walletCard(
                                title: "Foreign Wallet",
                                balance: "USD 12,500.55",
                                pending: "GMD 350.00",
                                date: "2025-09-26",
                                gradient: const LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    Color(0xFF4A4A4A),
                                    Color(0xFF333333),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10 * scale),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(2, (index) {
                            bool isActive = _currentPage == index;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              height: 10 * scale,
                              width: 10 * scale,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isActive
                                    ? AppColors.primaryColor
                                    : AppColors.primaryColor.withOpacity(0.3),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 25 * scale),

                  // 🟢 Icon Row with Labels
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _iconWithLabel(Icons.add, "Add Money",
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>LinkBankAccount()));
                      }
                      ),
                      _iconWithLabel(
                        Icons.send_rounded,
                        "Send Money",
                        rotate: true,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SendMoney(),
                            ),
                          );
                        },
                      ),
                      _iconWithLabel(Icons.sync, "Convert Now",
                        onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> ConvertCurrency()));
                        }
                      ),
                      _iconWithLabelImage(
                        AppImages.loan,
                        "Loan Request",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoanApprove(),
                            ),
                          );
                        },
                      ),
                      _iconWithLabel(Icons.more_horiz, "More"),
                    ],
                  ),

                  SizedBox(height: 25 * scale),

                  // ⚪️ White Container Below Icons
                  Container(
                    height: 60,
                    width: 360,
                    padding: EdgeInsets.symmetric(horizontal: 16 * scale),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16 * scale),
                      border: Border.all(color: Colors.grey.shade400),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Image.asset(AppImages.chart, height: 24, width: 24),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "Live Rate",
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w700),
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: const [
                            Text(
                              '1 GBP = 82.00 GMD',
                              style: TextStyle(
                                  color: Colors.green,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400),
                            ),
                            Text(
                              '+0.5% today',
                              style: TextStyle(
                                  color: Colors.green,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "FX Conversion History",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primaryColor,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, size: 13)
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        "Quick Send",
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryColor),
                      ),
                      Spacer(),
                      Text(
                        "Add Benificiary ",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primaryColor,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, size: 13)
                    ],
                  ),

                  // 🔵 New horizontal scrollable row with circular white containers
                  SizedBox(height: 16 * scale),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _circleImageWithLabel(AppImages.pic, "John"),
                        SizedBox(width: 16 * scale),
                        _circleImageWithLabel(AppImages.pic, "Kevin"),
                        SizedBox(width: 16 * scale),
                        _circleImageWithLabel(AppImages.pic, "Lyda"),
                        SizedBox(width: 16 * scale),
                        _circleImageWithLabel(AppImages.pic, "Marry"),
                        SizedBox(width: 16 * scale),
                        _circleImageWithLabel(AppImages.pic, "Evelyn"),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Latest Transactions",
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor),
                  ),
                  SizedBox(height: 10),
                  _transactionItem(
                    image: AppImages.profile,
                    title: 'Transfer from Elly',
                    time: '02:45pm',
                    amount: '+\$450.00',
                    isCredit: true,
                  ),
                  SizedBox(height: 10),
                  _transactionItem(
                    image: AppImages.spotify,
                    title: 'Spotify Premium Subscription',
                    time: '11:35am',
                    amount: '-\$8.00',
                    isCredit: false,
                  ),
                  SizedBox(height: 20 * scale),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Wallet Card
  Widget _walletCard({
    required String title,
    required String balance,
    required String pending,
    required String date,
    LinearGradient? gradient,
  }) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12),
        height: 190,
        width: 327,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(title, style: const TextStyle(color: Colors.white)),
                  const Spacer(),
                  Image.asset(
                    AppImages.wallet,
                    height: 14,
                    width: 12,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                "Available Balance",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
              Text(
                balance,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const Divider(color: Colors.white54),
              Row(
                children: const [
                  Text(
                    "Pending Amount",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "Last Settlement",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    pending,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    date,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    height: 25,
                    width: 120,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        "View Detail",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 25,
                    width: 120,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        "Convert",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Icon + Label with onTap
  Widget _iconWithLabel(IconData icon, String label,
      {bool rotate = false, VoidCallback? onTap}) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Center(
              child: rotate
                  ? Transform(
                transform: Matrix4.rotationZ(-pi / 4),
                alignment: Alignment.center,
                child: Icon(icon, size: 22, color: Colors.white),
              )
                  : Icon(icon, size: 22, color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  // 🔹 Icon + Image + Label with onTap
  Widget _iconWithLabelImage(String imagePath, String label,
      {VoidCallback? onTap}) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Center(
              child: Image.asset(imagePath, height: 40, width: 40),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  // 🔹 New Circular Image + Label
  Widget _circleImageWithLabel(String imagePath, String label) {
    return Column(
      children: [
        Container(
          height: 60,
          width: 60,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.contain,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
        ),
        SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  // 🔹 Transaction Item
  Widget _transactionItem({
    required String image,
    required String title,
    required String time,
    required String amount,
    required bool isCredit,
  }) {
    return Container(
      height: 60,
      width: 360,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade400),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset(image, height: 30, width: 30),
          SizedBox(width: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:
                const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
              ),
              Text(
                time,
                style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                    fontWeight: FontWeight.w400),
              ),
            ],
          ),
          const Spacer(),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                    color: isCredit ? Colors.green : Colors.red,
                    fontSize: 13,
                    fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
