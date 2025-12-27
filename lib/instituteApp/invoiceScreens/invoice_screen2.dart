import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:retails_app/instituteApp/AppImages/AppImages.dart';
import '../AppColors/Colours.dart';
import '../HomeScreenInstitute/backgrounddecoration.dart';
import 'invoice_comletion_screen.dart';

class InvoiceScreen2 extends StatelessWidget {
  final String invoiceNumber;
  final String customerName;
  final InvoiceData invoiceData;

  const InvoiceScreen2({
    super.key,
    required this.invoiceNumber,
    required this.customerName,
    required this.invoiceData,
  });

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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(context),

                    // Invoice title outside white container
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Invoice #$invoiceNumber - $customerName',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Main white container body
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

  // ────── HEADER ──────
  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _iconButton(
            icon: Icons.arrow_back,
            onPressed: () => Navigator.pop(context),
          ),
          _iconButton(icon: Icons.info_outline, onPressed: () {}),
        ],
      ),
    );
  }

  Widget _iconButton({required IconData icon, required VoidCallback onPressed}) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primaryColor, width: 1.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: IconButton(
        icon: Icon(icon, color: AppColors.primaryColor, size: 20),
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
      ),
    );
  }

  // ────── BODY ──────
  Widget _body(BuildContext context, BoxConstraints constraints) {
    final isSmall = constraints.maxWidth < 600;
    final pad = isSmall ? 16.0 : 24.0;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: EdgeInsets.symmetric(horizontal: pad, vertical: 20),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Invoice",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Review the details below before processing',
                    style: TextStyle(fontSize: 13, color: AppColors.primaryColor),
                  ),
                  const SizedBox(height: 10),

                  // Amount box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade200, width: 2),
                    ),
                    child: Column(
                      children: [
                        Image.asset(AppImages.cashicon),
                        const SizedBox(height: 10),
                        Text(
                          '\$${invoiceData.amount.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                            color: AppColors.text,
                          ),
                        ),
                        const Text('Invoice - unpaid',
                            style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Transaction Details
                  _sectionCard(
                    title: 'Transaction Details',
                    children: [
                      _detailRow('Bill to', invoiceData.billTo),
                      _detailRow('Email', invoiceData.email),
                      _detailRow('Date', invoiceData.date),
                      _detailRow('Due Date', invoiceData.dueDate),
                      _detailRow(
                          'Amount', '\$${invoiceData.amount.toStringAsFixed(2)}'),
                      _detailRow('Item (x1)', invoiceData.item),
                      const Divider(),
                      _transactionIdRow(invoiceData.transactionId, context),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Summary Section
                  _sectionCard(
                    title: 'Summary',
                    children: [
                      _summaryRow('Subtotal',
                          '\$${invoiceData.subtotal.toStringAsFixed(2)}'),
                      _summaryRow('Net Total',
                          '\$${invoiceData.netTotal.toStringAsFixed(2)}',
                          bold: true),
                      _summaryRow('Amount Paid',
                          '\$${invoiceData.amountPaid.toStringAsFixed(2)}'),
                      const Divider(),
                      _summaryRow('Amount Due',
                          '\$${invoiceData.amountDue.toStringAsFixed(2)}',
                          bold: true, large: true),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Footer Buttons
          Padding(
            padding: const EdgeInsets.only(bottom: 16, top: 8),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: const BorderSide(
                              color: AppColors.primaryColor, width: 1.5),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        'Back',
                        style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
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
                            builder: (_) => const InvoiceCompletionScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        'Continue & Process',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ────── Helper Widgets ──────
  Widget _sectionCard({required String title, required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const Divider(),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Colors.black87)),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  Widget _transactionIdRow(String id, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Transaction ID',
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
        Row(
          children: [
            Text(id,
                style:
                const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
            const SizedBox(width: 8),
            InkWell(
              onTap: () {
                Clipboard.setData(ClipboardData(text: id));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Transaction ID copied')),
                );
              },
              child: const Icon(Icons.copy, size: 16, color: AppColors.primaryColor),
            ),
          ],
        ),
      ],
    );
  }

  Widget _summaryRow(String label, String value,
      {bool bold = false, bool large = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  fontSize: large ? 16 : 14,
                  fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
          Text(value,
              style: TextStyle(
                  fontSize: large ? 16 : 14,
                  fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}

// ────── Data Model ──────
class InvoiceData {
  final String billTo;
  final String email;
  final String date;
  final String dueDate;
  final double amount;
  final String item;
  final String transactionId;
  final double subtotal;
  final double netTotal;
  final double amountPaid;
  final double amountDue;

  InvoiceData({
    required this.billTo,
    required this.email,
    required this.date,
    required this.dueDate,
    required this.amount,
    required this.item,
    required this.transactionId,
    required this.subtotal,
    required this.netTotal,
    required this.amountPaid,
    required this.amountDue,
  });
}

// ────── DEMO LAUNCHER ──────
class InvoicePreviewLauncher extends StatelessWidget {
  const InvoicePreviewLauncher({super.key});

  @override
  Widget build(BuildContext context) {
    final demoData = InvoiceData(
      billTo: 'John Doe',
      email: 'johndoe@example.com',
      date: '2025-11-01',
      dueDate: '2025-11-10',
      amount: 250.00,
      item: 'Web Development Services',
      transactionId: 'TXN-AB12345XYZ',
      subtotal: 250.00,
      netTotal: 250.00,
      amountPaid: 0.00,
      amountDue: 250.00,
    );

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => InvoiceScreen2(
                  invoiceNumber: 'INV-1001',
                  customerName: 'John Doe',
                  invoiceData: demoData,
                ),
              ),
            );
          },
          child: const Text(
            "Preview Invoice Screen",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
