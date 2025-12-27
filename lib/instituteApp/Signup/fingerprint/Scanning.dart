import 'package:flutter/material.dart';
import '../../AppColors/Colours.dart';
import '../../AppImages/AppImages.dart';
import '../passcode/passcode.dart';

class Scanning extends StatefulWidget {
  const Scanning({super.key});

  @override
  State<Scanning> createState() => _ScanningState();
}

class _ScanningState extends State<Scanning> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.bottomCenter, // 🟢 Keep bottom aligned
          children: [
            // 📄 Main Content
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔙 Back Button
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 38,
                      width: 38,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.primaryColor,
                          width: 2.0,
                        ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.only(left: 6),
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: AppColors.primaryColor,
                          size: 15,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // 🟣 Title
                  Center(
                    child: Text(
                      "Scanning..",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Center(
                    child: Text(
                      "Once your scanning is complete, you \n will be able to sign in by using \n fingerprint",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),

                  const Spacer(),

                ],
              ),
            ),

            // 🟤 Curved Bottom Container
            Align(
              alignment: Alignment.bottomLeft, // ✅ placed at bottom left
              child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 200,
                  decoration: const BoxDecoration(
                    color: Color(0xFFf3e6d5),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(180), // 🟢 big round curve
                    ),
                  ),
                  child: GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> Passcode()));
                      },
                      child: Icon(Icons.fingerprint,size: 55,color: AppColors.primaryColor,))
              ),
            ),
          ],
        ),
      ),
    );
  }
}
