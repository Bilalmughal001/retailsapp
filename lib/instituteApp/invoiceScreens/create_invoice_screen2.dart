import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import '../HomeScreenInstitute/backgrounddecoration.dart';
import 'invoice_screen2.dart';

class CreateInvoiceScreen2 extends StatelessWidget {
  const CreateInvoiceScreen2({super.key});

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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back arrow with smaller bordered container
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primaryColor, width: 1.2),
              borderRadius: BorderRadius.circular(8),
              color: Colors.transparent,
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back,
                  color: AppColors.primaryColor, size: 20),
              onPressed: () => Navigator.pop(context),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ),

          // Info icon with smaller bordered container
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

  Widget _body(BuildContext context, BoxConstraints c) {
    final isSmall = c.maxWidth < 600;
    final pad = isSmall ? 16.0 : 24.0;

    return StatefulBuilder(
      builder: (context, setState) {
        final billCtrl = TextEditingController();
        final curCtrl = TextEditingController();
        final items = <Map<String, String>>[];

        void addItem() {
          final now = DateTime.now();
          final date = '${now.month}/${now.day}/${now.year}';
          final time =
              '${now.hour}:${now.minute.toString().padLeft(2, '0')} ${now.hour >= 12 ? 'PM' : 'AM'}';
          final inv = 'INV-${items.length + 1}';
          final cust = 'Customer ${items.length + 1}';
          final amt = '${(items.length + 1) * 100}.00';
          setState(() => items.add({
            'date': date,
            'time': time,
            'invoiceNumber': inv,
            'customerName': cust,
            'amount': amt,
          }));
        }

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Create Invoice',
                      style:
                      TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(
                    'Set 1 of 4',
                    style: TextStyle(
                        fontSize: 13,
                        color: AppColors.primaryColor.withOpacity(0.6)),
                  ),
                  const SizedBox(height: 10),
                  _stepIndicator(isSmall),
                  const SizedBox(height: 10),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                padding: EdgeInsets.symmetric(horizontal: pad),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            _form(billCtrl, curCtrl, isSmall),
                            const SizedBox(height: 20),
                            const Divider(),
                            if (items.isNotEmpty)
                              ...items.map((i) => _tile(i)).toList(),
                            _addButton(isSmall, addItem),
                            const SizedBox(height: 20),
                            _summary(isSmall),
                            const SizedBox(height: 80),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16, top: 8),
                      child: Row(
                        children: [
                          // Cancel button with proper height & border
                          Expanded(
                            child: SizedBox(
                              height: 50,
                              child: TextButton(
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    side: const BorderSide(
                                      color: AppColors.primaryColor,
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                                onPressed: () {},
                                child: const Text(
                                  'Cancel',
                                  style: TextStyle(
                                      color: AppColors.primaryColor,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: SizedBox(
                              height: 50,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => InvoiceScreen2(
                                        invoiceNumber: 'INV-001',
                                        customerName: 'John Doe',
                                        invoiceData: InvoiceData(
                                          billTo: billCtrl.text,
                                          email: 'nadeamm@gmail.com',
                                          date: '',
                                          dueDate: '',
                                          amount: 12,
                                          item: 'item',
                                          transactionId: 'TXN123',
                                          subtotal: 2,
                                          netTotal: 12,
                                          amountPaid: 12,
                                          amountDue: 12,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'Save',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600),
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
            ),
          ],
        );
      },
    );
  }

  Widget _stepIndicator(bool isSmall) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _step('1', 'Create', true, isSmall),
        Expanded(
          child: Column(
            children: const [
              Divider(color: AppColors.primaryColor, thickness: 1),
              SizedBox(height: 20),
            ],
          ),
        ),
        _step('2', 'Confirm', false, isSmall),
      ],
    );
  }

  Widget _step(String num, String label, bool active, bool isSmall) {
    return Column(
      children: [
        CircleAvatar(
          radius: isSmall ? 18 : 22,
          backgroundColor:
          active ? AppColors.primaryColor : Colors.white,
          child: active
              ? Icon(Icons.check, color: Colors.white, size: isSmall ? 18 : 22)
              : Text(
            num,
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: isSmall ? 14 : 16,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(label,
            style: TextStyle(
              fontSize: isSmall ? 12 : 14,
              color: AppColors.primaryColor,
              fontWeight: active ? FontWeight.w600 : FontWeight.normal,
            )),
      ],
    );
  }

  Widget _form(TextEditingController bill, TextEditingController cur,
      bool isSmall) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _field('Bill to', 'Enter email address, name or username', bill,
            isSmall),
        SizedBox(height: isSmall ? 16 : 20),
        _field('Select Currency', 'Select Currency', cur, isSmall,
            suffix: Icons.arrow_drop_down),
      ],
    );
  }

  Widget _field(String label, String hint, TextEditingController ctrl,
      bool isSmall,
      {IconData? suffix}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: isSmall ? 13 : 15,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryColor)),
        const SizedBox(height: 8),
        TextField(
          controller: ctrl,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
                color: AppColors.primaryColor.withOpacity(0.4),
                fontSize: isSmall ? 14 : 16),
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(isSmall ? 8 : 10),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: isSmall ? 14 : 16,
              vertical: 14,
            ),
            suffixIcon: suffix != null
                ? Icon(suffix,
                color: AppColors.primaryColor, size: isSmall ? 24 : 28)
                : null,
          ),
        ),
      ],
    );
  }

  Widget _addButton(bool isSmall, VoidCallback onTap) {
    return Container(
      width: double.infinity,
      height: isSmall ? 48 : 54,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isSmall ? 8 : 10),
        border: Border.all(
            color: AppColors.primaryColor, width: 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(isSmall ? 8 : 10),
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Add Item or Services',
                style: TextStyle(
                    fontSize: isSmall ? 14 : 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryColor)),
            const SizedBox(width: 8),
            Container(
              padding: EdgeInsets.all(isSmall ? 2 : 3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primaryColor, width: 1.5),
              ),
              child: Icon(Icons.add,
                  size: isSmall ? 16 : 18, color: AppColors.primaryColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summary(bool isSmall) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200, width: 2),
      ),
      child: Column(
        children: [
          _sumRow('Subtotal', '\$ 0.00', isSmall),
          SizedBox(height: isSmall ? 12 : 14),
          _sumRow('Net Total', '\$ 0.00', isSmall),
          SizedBox(height: isSmall ? 12 : 14),
          _sumRow('Amount Paid', '\$ 0.00', isSmall),
          const SizedBox(height: 10),
          const Divider(thickness: 0.2),
          const SizedBox(height: 10),
          _sumRow('Amount Due', '\$ 0.00', isSmall),
        ],
      ),
    );
  }

  Widget _sumRow(String label, String value, bool isSmall) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: isSmall ? 13 : 15,
                color: Colors.black,
                fontWeight: FontWeight.normal)),
        Text(value,
            style: TextStyle(
                fontSize: isSmall ? 13 : 15,
                color: Colors.black,
                fontWeight: FontWeight.normal)),
      ],
    );
  }

  Widget _tile(Map<String, String> i) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(i['date']!,
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
              Text(i['time']!,
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Invoice #${i['invoiceNumber']} - ${i['customerName']}',
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, color: Colors.black)),
              Text('\$${i['amount']}',
                  style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF6B3B1C))),
            ],
          ),
        ],
      ),
    );
  }
}


