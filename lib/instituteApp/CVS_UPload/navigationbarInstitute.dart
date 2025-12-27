import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/AppImages/AppImages.dart';
import 'package:retails_app/instituteApp/CVS_UPload/quick_cvs_upload.dart';

import '../AppColors/Colours.dart';

class BottomNavigationInstitute extends StatefulWidget {
  const BottomNavigationInstitute({super.key});

  @override
  State<BottomNavigationInstitute> createState() => _BottomNavigationInstituteState();
}

class _BottomNavigationInstituteState extends State<BottomNavigationInstitute> {
  int _selectedIndex = 0;

  static final List<Widget> _screens = [
    const Center(child: Text('Progress Screen')),
    const Center(child: Text('Wallet Screen')),
    const QuickCVSUpload(),
    const Center(child: Text('Profile Screen')),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      extendBody: true,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        elevation: 6,
        shape: const CircleBorder(),
        onPressed: () {
          // You can later navigate to a scanner screen here
        },
        child: Image.asset(
          AppImages.profile,
          color: AppColors.text1,
          height: 30,
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 10,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              _buildNavItem('assets/merchantAssets/icons/progress.png', 0),
              _buildNavItem('assets/merchantAssets/icons/wallet.png', 1),
              const SizedBox(width: 40),
              _buildNavItem('assets/merchantAssets/icons/upload.png', 2),
              _buildNavItem('assets/merchantAssets/icons/profile.png', 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(String path, int index) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            path,
            color: isSelected ? AppColors.primaryColor : AppColors.text1,
            height: 25,
          ),
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 4.0),
              height: 3,
              width: 30,
              color: AppColors.primaryColor,
            ),
        ],
      ),
    );
  }
}





// import 'package:flutter/material.dart';
//
// import '../instituteApp/AppColors/Colours.dart';
//
// class BottomNavigation extends StatefulWidget {
//   const BottomNavigation({super.key});
//
//   @override
//   State<BottomNavigation> createState() => _BottomNavigationState();
// }
//
// class _BottomNavigationState extends State<BottomNavigation> {
//   int _selectedIndex = 0;
//
//   static final List<Widget> _screens = [
//
//   ];
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _screens[_selectedIndex],
//       extendBody: true,
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: AppColors.primaryColor,
//         elevation: 6,
//         shape: const CircleBorder(),
//         onPressed: () {
//           // Navigator.push(
//           //   context,
//           //   MaterialPageRoute(
//           //     builder: (context) => const LoanDisbursementsScreen(),
//           //   ),
//           // );
//         },
//         child: Image.asset(
//           'assets/merchantAssets/icons/scan.png',
//           color: AppColors.text1,
//           height: 30,
//         ),
//       ),
//       bottomNavigationBar: BottomAppBar(
//         color: Colors.white,
//         elevation: 10,
//         shape: const CircularNotchedRectangle(),
//         notchMargin: 8.0,
//         child: SizedBox(
//           height: 70,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: <Widget>[
//               _buildNavItem('assets/merchantAssets/icons/progress.png', 0),
//               _buildNavItem('assets/merchantAssets/icons/wallet.png', 1),
//               const SizedBox(width: 40), // space for FAB
//               _buildNavItem('assets/merchantAssets/icons/upload.png', 2),
//               _buildNavItem('assets/merchantAssets/icons/profile.png', 3),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildNavItem(String path, int index) {
//     final bool isSelected = _selectedIndex == index;
//     return GestureDetector(
//       onTap: () => _onItemTapped(index),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Image.asset(
//             path,
//             color: isSelected ? AppColors.primaryColor : AppColors.text1,
//             height: 25,
//           ),
//           if (isSelected)
//             Container(
//               margin: const EdgeInsets.only(top: 4.0),
//               height: 3,
//               width: 30,
//               color: AppColors.primaryColor,
//             ),
//         ],
//       ),
//     );
//   }
// }
