import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';
import '../bank_transfer_money/confirm_detail.dart';

class TransferMoneyWallet extends StatefulWidget {
  const TransferMoneyWallet({super.key});

  @override
  State<TransferMoneyWallet> createState() => _TransferMoneyWalletState();
}

class _TransferMoneyWalletState extends State<TransferMoneyWallet> {
  double amount = 0;
  String currencySymbol = '\$';
  String currencyCode = 'USD';
  Country? selectedCountry;

  final Map<String, Map<String, String>> countryCurrencyMap = {
    'US': {'code': 'USD', 'symbol': '\$'},
    'GB': {'code': 'GBP', 'symbol': '£'},
    'PK': {'code': 'PKR', 'symbol': '₨'},
    'IN': {'code': 'INR', 'symbol': '₹'},
    'AE': {'code': 'AED', 'symbol': 'د.إ'},
    'SA': {'code': 'SAR', 'symbol': '﷼'},
    'JP': {'code': 'JPY', 'symbol': '¥'},
    'CN': {'code': 'CNY', 'symbol': '¥'},
    'CA': {'code': 'CAD', 'symbol': 'C\$'},
    'AU': {'code': 'AUD', 'symbol': 'A\$'},
    'EU': {'code': 'EUR', 'symbol': '€'},
    'NG': {'code': 'NGN', 'symbol': '₦'},
    'BD': {'code': 'BDT', 'symbol': '৳'},
    'LK': {'code': 'LKR', 'symbol': 'Rs'},
    'SG': {'code': 'SGD', 'symbol': 'S\$'},
    'MY': {'code': 'MYR', 'symbol': 'RM'},
    'ZA': {'code': 'ZAR', 'symbol': 'R'},
    'CH': {'code': 'CHF', 'symbol': '₣'},
    'TH': {'code': 'THB', 'symbol': '฿'},
    'KR': {'code': 'KRW', 'symbol': '₩'},
    'TR': {'code': 'TRY', 'symbol': '₺'},
    'RU': {'code': 'RUB', 'symbol': '₽'},
  };

  final List<Map<String, String>> contacts = [
    {'name': 'Courtney Henry', 'phone': '+6738933127', 'image': AppImages.profile},
    {'name': 'Cody Fisher', 'phone': '+6738272427', 'image': AppImages.profile},
    {'name': 'Esther Howard', 'phone': '+6738561409', 'image': AppImages.profile},
    {'name': 'Annette Black', 'phone': '+6738407889', 'image': AppImages.profile},
    {'name': 'Darrell Steward', 'phone': '+6738312015', 'image': AppImages.profile},
    {'name': 'Wade Warren', 'phone': '+6738680190', 'image': AppImages.profile},
  ];

  String? selectedReceiver;

  @override
  void initState() {
    super.initState();
    selectedCountry = Country(
      countryCode: 'US',
      phoneCode: '1',
      e164Sc: 0,
      geographic: true,
      level: 1,
      name: 'United States',
      example: '2015550123',
      displayName: 'United States',
      displayNameNoCountryCode: 'United States',
      e164Key: '',
    );
  }

  void _selectCountry() {
    showCountryPicker(
      context: context,
      showPhoneCode: false,
      onSelect: (Country country) {
        setState(() {
          selectedCountry = country;
          _updateCurrencyFromCountry(country);
        });
      },
    );
  }

  void _updateCurrencyFromCountry(Country country) {
    final currencyData = countryCurrencyMap[country.countryCode];
    setState(() {
      currencyCode = currencyData?['code'] ?? 'USD';
      currencySymbol = currencyData?['symbol'] ?? '\$';
    });
  }

  void _onKeyPress(String value) {
    setState(() {
      if (value == 'x' || value == '00') {
        amount = 0;
      } else if (value == 'back') {
        amount = (amount ~/ 10).toDouble();
      } else {
        final newAmount = (amount * 10) + double.parse(value);
        if (newAmount <= 99999) {
          amount = newAmount;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width / 390;
    final h = MediaQuery.of(context).size.height / 844;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.screencolor,
        padding: EdgeInsets.symmetric(horizontal: 16 * w, vertical: 40 * h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            Text(
              "Transfer Money",
              style: TextStyle(
                color: AppColors.primaryColor,
                fontSize: 22 * w,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 14 * h),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("You’re sending", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      RichText(
                        text: TextSpan(
                          text: '$currencySymbol ',
                          style: const TextStyle(color: Colors.grey, fontSize: 18, fontWeight: FontWeight.w700),
                          children: [
                            TextSpan(
                              text: amount.toStringAsFixed(0),
                              style: TextStyle(
                                color: amount == 0 ? Colors.grey : AppColors.primaryColor,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: _selectCountry,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(color: Colors.grey.shade300, width: 1),
                          ),
                          child: Row(
                            children: [
                              Text(selectedCountry!.flagEmoji, style: const TextStyle(fontSize: 18)),
                              const SizedBox(width: 6),
                              Text('${selectedCountry!.countryCode} ($currencyCode)',
                                  style: const TextStyle(color: Colors.black54, fontSize: 13, fontWeight: FontWeight.w500)),
                              const Icon(Icons.arrow_drop_down, color: Colors.grey),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text("Receiver", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 11, color: AppColors.primaryColor)),
                  const SizedBox(height: 6),
                  Container(
                    height: 64 * h,
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedReceiver,
                        hint: const Text("Select Receiver"),
                        isExpanded: true,
                        icon: const Icon(Icons.arrow_drop_down),
                        dropdownColor: Colors.white,
                        items: contacts.map((contact) {
                          return DropdownMenuItem<String>(
                            value: contact['name'],
                            child: Row(
                              children: [
                                CircleAvatar(backgroundImage: AssetImage(contact['image']!), radius: 18),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(contact['name']!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                                      Text(contact['phone']!, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (value) => setState(() => selectedReceiver = value),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16 * h),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: GridView.count(
                        crossAxisCount: 3,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 2,
                        crossAxisSpacing: 2,
                        childAspectRatio: 1.3,
                        children: [
                          ...['1','2','3','4','5','6','7','8','9','00','0','back'].map((key) => GestureDetector(
                            onTap: () => _onKeyPress(key),
                            child: Center(
                              child: key == '00'
                                  ? Text("00", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold))
                                  : key == 'back'
                                  ? Icon(Icons.backspace_outlined, size: 24, color: amount == 0 ? Colors.grey : AppColors.primaryColor)
                                  : Text(key, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: key == '0' && amount == 0 ? Colors.grey : AppColors.primaryColor)),
                            ),
                          )),
                        ],
                      ),
                    ),
                    SizedBox(height: 8 * h),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ConfirmDetail(
                              amount: amount,
                              currencySymbol: currencySymbol,
                              currencyCode: currencyCode,
                              selectedCountry: selectedCountry,
                              selectedReceiver: selectedReceiver,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        minimumSize: Size(double.infinity, 44 * h),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text("Transfer", style: TextStyle(color: Colors.white, fontSize: 15 * w, fontWeight: FontWeight.w600)),
                    ),
                    const SizedBox(height: 39),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
