import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import 'linked_3.dart';

class LinkYourBankAccount extends StatefulWidget {
  const LinkYourBankAccount({super.key});

  @override
  State<LinkYourBankAccount> createState() => _LinkYourBankAccountState();
}

class _LinkYourBankAccountState extends State<LinkYourBankAccount> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> _banks = [
    {'name': 'MegaBank', 'status': 'Not connected', 'icon': AppImages.circle},
    {'name': 'GreenTrust Bank', 'status': 'Not connected', 'icon': AppImages.leaf},
    {'name': 'First National Bank', 'status': 'Not connected', 'icon': AppImages.bin},
    {'name': 'Allied Savings', 'status': 'Not connected', 'icon': AppImages.saivng},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔙 Back + Notification Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton.outlined(
                    style: IconButton.styleFrom(
                      side: const BorderSide(color: AppColors.primaryColor, width: 1),
                      padding: const EdgeInsets.all(6),
                      minimumSize: const Size(38, 38),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: AppColors.primaryColor,
                      size: 20,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  IconButton.outlined(
                    style: IconButton.styleFrom(
                      side: const BorderSide(color: AppColors.primaryColor, width: 1),
                      padding: const EdgeInsets.all(6),
                      minimumSize: const Size(38, 38),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(
                      Icons.notifications_outlined,
                      color: AppColors.primaryColor,
                      size: 20,
                    ),
                    onPressed: () {},
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // 🏦 Title
              const Text(
                "Link Your Bank Account",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                ),
              ),

              const SizedBox(height: 15),

              // 🔍 Search Field
              TextField(
                cursorColor: AppColors.primaryColor,
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search for your bank...',
                  hintStyle: TextStyle(
                    color: AppColors.primaryColor.withOpacity(0.6),
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColors.primaryColor,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 16,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: AppColors.primaryColor.withOpacity(0.3),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: AppColors.primaryColor,
                      width: 1.5,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // 💼 Popular Banks Label
              const Text(
                "Popular Banks",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                ),
              ),

              const SizedBox(height: 15),

              // 🏦 Bank List
              Expanded(
                child: ListView.separated(
                  itemCount: _banks.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final bank = _banks[index];
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryColor.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Image.asset(
                            bank['icon']!,
                            width: 24,
                            height: 24,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        title: Text(
                          bank['name']!,
                          style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        subtitle: Text(
                          bank['status']!,
                          style: TextStyle(
                            color: AppColors.primaryColor.withOpacity(0.6),
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                          ),
                        ),
                        trailing: Container(
                          height: 40,
                          width: 40,
                          decoration: const BoxDecoration(
                            color: AppColors.primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>LinkBankAccount3()));
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
