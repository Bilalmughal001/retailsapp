import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import 'currency_exchange_screen.dart'; // ✅ For AppImages.flow

class MoneyMovementScreen extends StatelessWidget {
  const MoneyMovementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // 🔙 Back Button
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.primaryColor),
                    ),
                    child: InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(10),
                      child: const Padding(
                        padding:
                        EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          color: Colors.black,
                          size: 22,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Money Movement",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 20),

                  const DateFilterDropdown(),
                  const SizedBox(height: 25),

                  // ✅ First Row (Green + Red)
                  Row(
                    children: [
                      StatsCard(
                        title: 'Total Income\n (Inflow)',
                        amount: '\$2,100.50',
                        iconPath: AppImages.flow,
                        iconColor: Colors.greenAccent,
                      ),
                      const SizedBox(width: 15),
                      StatsCard(
                        title: 'Total Expenses\n (Outflow)',
                        amount: '\$1,450.75',
                        iconPath: AppImages.flow,
                        iconColor: Colors.redAccent,
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  // ✅ Second Row (Brown + Graph)
                  Row(
                    children: [
                      StatsCard(
                        title: 'Overall Progress',
                        amount: '75%',
                        iconPath:
                        'assets/instituteAssets/invoice/curvearrow.png', // ✅ updated
                        iconColor: AppColors.primaryColor,
                      ),
                      const SizedBox(width: 15),
                      Container(height: 70,
                      width: 165,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white,
                        ),
                        child: Image.asset(AppImages.twoarrow,),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // ✅ Buttons
                  CustomButton(
                    iconPath: 'assets/merchantAssets/icons/add.png',
                    iconColor: Colors.orange,
                    text: 'Cash In /Out',
                    onTap: () {},
                  ),
                  CustomButton(
                    iconPath: 'assets/merchantAssets/icons/up.png',
                    iconColor: Colors.blue,
                    text: 'P2P Transfer',
                    onTap: () {},
                  ),
                  CustomButton(
                    iconPath: 'assets/merchantAssets/icons/swap.png',
                    iconColor: Colors.green,
                    text: 'FX Exchange',
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>CurrencyExchangeScreen()));
                      },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🔽 Date Filter Dropdown
class DateFilterDropdown extends StatefulWidget {
  const DateFilterDropdown({super.key});

  @override
  State<DateFilterDropdown> createState() => _DateFilterDropdownState();
}

class _DateFilterDropdownState extends State<DateFilterDropdown> {
  final List<String> _options = [
    'Last 7 Days',
    'Last 15 Days',
    'Last 30 Days',
    'This Year',
  ];

  String _selected = 'Last 30 Days';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final RenderBox box = context.findRenderObject() as RenderBox;
        final Offset topLeft = box.localToGlobal(Offset.zero);
        final RelativeRect position = RelativeRect.fromLTRB(
          topLeft.dx,
          topLeft.dy + box.size.height,
          topLeft.dx + box.size.width,
          topLeft.dy,
        );

        final selected = await showMenu<String>(
          context: context,
          position: position,
          items: _options
              .map(
                (o) => PopupMenuItem<String>(
              value: o,
              child: Text(
                o,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          )
              .toList(),
          color: Colors.white,
        );

        if (selected != null && selected != _selected) {
          setState(() => _selected = selected);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey, width: 0.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.keyboard_arrow_down,
              color: Colors.black,
              size: 20,
            ),
            const SizedBox(width: 10),
            Text(
              _selected,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🔽 StatsCard
class StatsCard extends StatelessWidget {
  final String title;
  final String amount;
  final String iconPath;
  final Color iconColor;
  final bool showGraph;

  const StatsCard({
    super.key,
    required this.title,
    required this.amount,
    required this.iconPath,
    required this.iconColor,
    this.showGraph = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -8,
            left: 0,
            right: 0,
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: iconColor,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: showGraph
                ? Center(
              // ✅ replaced graph placeholder with image
              child: Image.asset(
                iconPath,
                height: 35,
                width: 35,
                fit: BoxFit.contain,
              ),
            )
                : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 30,
                  width: 30,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: iconColor,
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(
                    iconPath,
                    color: Colors.white,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 4),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      amount,
                      style: TextStyle(
                        color: iconColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 🔽 Custom Button
class CustomButton extends StatelessWidget {
  final String iconPath;
  final Color iconColor;
  final String text;
  final VoidCallback onTap;

  const CustomButton({
    super.key,
    required this.iconPath,
    required this.iconColor,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          height: 75,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                height: 28,
                width: 28,
                decoration: BoxDecoration(
                  color: iconColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.black,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
