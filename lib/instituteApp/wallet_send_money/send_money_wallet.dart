import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/wallet_send_money/wallet_transfer.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import '../bank_transfer_money/bank_select.dart';

class SendMoney extends StatefulWidget {
  const SendMoney({super.key});

  @override
  State<SendMoney> createState() => _SendMoneyState();
}

class _SendMoneyState extends State<SendMoney> {
  // ✅ Dummy data for 6 contacts
  final List<Map<String, String>> contacts = [
    {
      'name': 'Courtney Henry',
      'phone': '+6738933127',
      'image': AppImages.profile,
    },
    {
      'name': 'Cody Fisher',
      'phone': '+6738272427',
      'image': AppImages.profile,
    },
    {
      'name': 'Esther Howard',
      'phone': '+6738561409',
      'image': AppImages.profile,
    },
    {
      'name': 'Annette Black',
      'phone': '+6738407889',
      'image': AppImages.profile,
    },
    {
      'name': 'Darrell Steward',
      'phone': '+6738312015',
      'image': AppImages.profile,
    },
    {
      'name': 'Wade Warren',
      'phone': '+6738680190',
      'image': AppImages.profile,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final w = screenWidth / 390;
    final h = screenHeight / 844;

    return Scaffold(
      body: Stack(
        children: [
          // Background color
          Container(
            height: screenHeight,
            width: double.infinity,
            color: AppColors.screencolor,
          ),

          // Light bottom background
          Positioned(
            top: 210 * h,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
            ),
          ),

          // Scrollable content
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16 * w, vertical: 20 * h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16 * h),

                // Back button
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 38 * h,
                    width: 38 * w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.primaryColor,
                        width: 2,
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.only(left: 5),
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.primaryColor,
                        size: 18,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 12 * h),

                // Title
                Text(
                  "Send Money",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 24 * w,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 5),

                // Subtitle
                Text(
                  "Choose delivery method to deliver your card",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 14 * w,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                SizedBox(height: 20 * h),

                // Delivery options container
                Center(
                  child: Container(
                    height: 110,
                    width: 337,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // ✅ Wallet option now navigates to WalletTransfer screen
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const WalletTransfer(),
                              ),
                            );
                          },
                          child: _buildOption(
                            icon: AppImages.creditcard_outlined,
                            label: "Wallet",
                          ),
                        ),

                        const Spacer(),

                        GestureDetector(
                          onTap: (){
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SelectBank(),
                              ),
                            );
                          },
                          child: _buildOption(
                            icon: AppImages.bank_outlined,
                            label: "Bank",
                          ),
                        ),
                        const Spacer(),

                        _buildOption(
                          icon: AppImages.qr_outlined,
                          label: "QR Code",
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),
                Text(
                  "Recent Recipient",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 10),

                // Recent Recipients
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(
                      5,
                          (index) => Container(
                        height: 142,
                        width: 107,
                        margin: EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: AppColors.screencolor,
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 68,
                                width: 68,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(32),
                                  color: Colors.white,
                                ),
                                child: Image.asset(AppImages.profile),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              "Audrey",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryColor,
                              ),
                            ),
                            Text(
                              "+123123123",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 30),

                // All Contacts container
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "All Contacts",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 12),
                      // Search Field
                      TextField(
                        decoration: InputDecoration(
                          hintText: "Search contact",
                          prefixIcon:
                          Icon(Icons.search, color: AppColors.text1),
                          fillColor: Colors.white,
                          filled: true,
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 0, horizontal: 16),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.grey.shade400,
                              width: 1,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: AppColors.primaryColor,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // ✅ All 6 Contacts List
                      ...contacts.map(
                            (contact) => ContactTile(
                          name: contact['name']!,
                          phone: contact['phone']!,
                          imagePath: contact['image']!,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 50 * h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Small widget for delivery method icons
  Widget _buildOption({required String icon, required String label}) {
    return Column(
      children: [
        Container(
          height: 52,
          width: 52,
          decoration: BoxDecoration(
            color: AppColors.screencolor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(icon, height: 20, width: 20),
          ),
        ),
        const SizedBox(height: 5),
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
}

// ✅ Custom Contact Tile Widget
class ContactTile extends StatelessWidget {
  final String name;
  final String phone;
  final String imagePath;

  const ContactTile({
    super.key,
    required this.name,
    required this.phone,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          // Profile image
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: AppColors.screencolor,
            ),
            child: ClipOval(
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.person,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Contact info
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryColor,
                ),
              ),
              Text(
                phone,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.text1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
