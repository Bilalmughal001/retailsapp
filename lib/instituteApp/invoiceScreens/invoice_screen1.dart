// invoice_screen1.dart
import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import '../HomeScreenInstitute/backgrounddecoration.dart';

class Invoice {
  final String invoiceNumber;
  final String type;
  final String company;
  final String amount;
  final String dueDate;
  final String status;

  Invoice({
    required this.invoiceNumber,
    required this.type,
    required this.company,
    required this.amount,
    required this.dueDate,
    required this.status,
  });
}

class InvoicesScreen extends StatelessWidget {
  const InvoicesScreen({super.key});

  List<Invoice> _invoices() => [
    Invoice(
        invoiceNumber: 'INV-2025000124',
        type: 'Bank Transfer',
        company: 'ABC Corporation Ltd',
        amount: '\$1.25k',
        dueDate: '2025-01-15',
        status: 'Pending'),
    Invoice(
        invoiceNumber: 'INV-2025000125',
        type: 'Pending',
        company: 'XYZ School Ltd',
        amount: '\$1.25k',
        dueDate: '2025-01-15',
        status: 'Pending'),
    Invoice(
        invoiceNumber: 'INV-2025000126',
        type: 'Bank Transfer',
        company: 'BBC Corporation Ltd',
        amount: '\$1.25k',
        dueDate: '2025-01-15',
        status: 'Pending'),
  ];

  @override
  Widget build(BuildContext context) {
    final invoices = _invoices();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Stack(
          children: [
            const BackgroundDecoration(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _header(context),
                const SizedBox(height: 16),
                _searchBar(),
                const SizedBox(height: 16),
                _filterTabs(),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      'Invoice Reconciliation',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(child: _list(invoices)),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        backgroundColor: AppColors.primaryColor,
        onPressed: () {},
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(height: 4),
          const Text(
            'Invoices',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Invoices History',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryColor,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.filter_list,
                    color: Colors.white, size: 15),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search Invoice ID',
              hintStyle: const TextStyle(
                color: AppColors.primaryColor,
                fontSize: 14,
              ),
              prefixIcon:
              const Icon(Icons.search, color: AppColors.primaryColor),
              filled: true,
              fillColor: Colors.white,
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide:
                const BorderSide(color: AppColors.primaryColor, width: 1.2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: StatefulBuilder(
        builder: (context, setState) {
          String selected = '7Days';
          return Row(
            children: ['7 Days', '15 Days', '30 Days', 'This Year']
                .map((label) {
              final value = label.replaceAll(' ', '');
              final isSel =
                  selected == '${value}Days' || selected == value;
              return [
                GestureDetector(
                  onTap: () => setState(() =>
                  selected = value == 'ThisYear' ? value : '${value}Days'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSel
                          ? AppColors.primaryColor
                          : Colors.transparent,
                      border: Border.all(
                          color: AppColors.primaryColor, width: 1.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      label,
                      style: TextStyle(
                        color: isSel
                            ? Colors.white
                            : AppColors.primaryColor,
                        fontSize: 12,
                        fontWeight:
                        isSel ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ];
            }).expand((w) => w).toList()
              ..removeLast(),
          );
        },
      ),
    );
  }

  Widget _list(List<Invoice> invoices) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            '${invoices.length} Results',
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: invoices.length,
            itemBuilder: (_, i) => _card(invoices[i]),
          ),
        ),
      ],
    );
  }

  Widget _card(Invoice inv) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primaryColor.withOpacity(0.2),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withOpacity(0.08),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(inv.invoiceNumber,
                  style: const TextStyle(
                      fontSize: 12, color: Colors.grey)),
              Text(inv.amount,
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(inv.type,
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  inv.status,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(inv.company,
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
              Text('Due Date: ${inv.dueDate}',
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}
