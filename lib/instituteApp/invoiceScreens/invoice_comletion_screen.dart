// invoice_completion_screen.dart
import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import '../HomeScreenInstitute/backgrounddecoration.dart';
import 'invoice_screen1.dart';

class InvoiceCompletionScreen extends StatelessWidget {
  const InvoiceCompletionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                const BackgroundDecoration(),
                Column(
                  children: [
                    _header(context),
                    Expanded(child: _body(context, constraints)),
                    _footer(context),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primaryColor, width: 1.2),
              borderRadius: BorderRadius.circular(8),
              color: Colors.transparent,
            ),
            child: IconButton(
              icon: const Icon(Icons.info_outline,
                  color: AppColors.primaryColor, size: 20),
              onPressed: () {},
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _body(BuildContext context, BoxConstraints constraints) {
    final isSmall = constraints.maxWidth < 600;
    final cardWidth =
    constraints.maxWidth > 500 ? 400.0 : constraints.maxWidth - 40;

    return Center(
      child: SingleChildScrollView(
        child: Container(
          width: cardWidth,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: EdgeInsets.all(isSmall ? 24 : 32),
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  Column(
                    children: [
                      const SizedBox(height: 40),
                      Text(
                        'Invoice Completed\nSuccessfully',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isSmall ? 20 : 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Your invoice has been processed successfully',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        '\$90,000.00',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _billToSection(isSmall),
                      const SizedBox(height: 24),
                      _transactionDetails(isSmall),
                      const SizedBox(height: 24),
                      _totalRow(),
                      const SizedBox(height: 12),
                    ],
                  ),
                  Positioned(
                    top: -50,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                        Container(
                          width: 70,
                          height: 70,
                          decoration: const BoxDecoration(
                            color: AppColors.primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.check,
                              color: Colors.white, size: 38),
                        ),
                      ],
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

  Widget _billToSection(bool isSmall) {
    return Column(
      children: [
        const Text(
          'Bill To',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person, size: 30, color: Colors.orangeAccent),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Michael',
                  style: TextStyle(
                      fontSize: 17, fontWeight: FontWeight.w500),
                ),
                Text(
                  'Just Now',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _transactionDetails(bool isSmall) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Transaction Details',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        _row('Transfer fee', '\$0.00', isSmall),
        const SizedBox(height: 8),
        _row('Service charge', '\$0.00', isSmall),
      ],
    );
  }

  Widget _row(String label, String value, bool isSmall) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isSmall ? 13 : 15,
            color: AppColors.primaryColor.withOpacity(0.6),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isSmall ? 13 : 15,
            fontWeight: FontWeight.w500,
            color: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _totalRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          'Total Payment',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        Text(
          '\$90,000.00',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }

  Widget _footer(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {},
              child: const Text(
                'Download PDFs',
                style:
                TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side:
                  const BorderSide(color: AppColors.primaryColor, width: 1.5),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const InvoicesScreen()),
                );
              },
              child: const Text(
                'Back to Home',
                style: TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
