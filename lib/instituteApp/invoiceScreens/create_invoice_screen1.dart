import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/AppImages/AppImages.dart';

import '../AppColors/Colours.dart';
import '../HomeScreenInstitute/backgrounddecoration.dart';
import 'create_invoice_screen2.dart';

// Invoice Screen
class CreateInvoiceScreen extends StatelessWidget {
  const CreateInvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Stack(
          children: [
            // Background Decorative Circles
            const BackgroundDecoration(),

            // Main Content
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppBarSection(),
                Expanded(child: Center(child: const CreateInvoiceButton())),
              ],
            ),

            // Floating Action Button
            const Positioned(
              bottom: 24,
              right: 24,
              child: CustomFloatingActionButton(),
            ),
          ],
        ),
      ),
    );
  }
}

// AppBar Section Component
class AppBarSection extends StatelessWidget {
  const AppBarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: Colors.transparent,
              border: Border.all(color: AppColors.primaryColor),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Icon(Icons.arrow_back_ios,size: 18,color: AppColors.primaryColor,),
            ),
          ),

          const SizedBox(height: 10),
          const Text(
             'Invoice',
            style: TextStyle(
              fontSize: 24,
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// Create Invoice Button Component
class CreateInvoiceButton extends StatelessWidget {
  const CreateInvoiceButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
         AppImages.invoice,
          height: 60,
        ),

        const SizedBox(height: 16),
        const Text(
           'Create New Invoice',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }
}

// Custom Floating Action Button
class CustomFloatingActionButton extends StatelessWidget {
  const CustomFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                CreateInvoiceScreen2(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return child; // Disable transition animation to avoid Hero conflicts
            },
          ),
        );
      },
      shape: const CircleBorder(),
      backgroundColor: AppColors.primaryColor,
      child: const Icon(Icons.add, color: Colors.white, size: 28),
    );
  }
}

// lib/widgets/background_decoration.dart
