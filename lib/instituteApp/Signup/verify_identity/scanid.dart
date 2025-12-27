import 'package:flutter/material.dart';
import 'package:retails_app/instituteApp/Signup/verify_identity/scanid1.dart';

import '../../AppImages/AppImages.dart';

class Scanid extends StatefulWidget {
  const Scanid({super.key});

  @override
  State<Scanid> createState() => _ScanidState();
}

class _ScanidState extends State<Scanid> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.only(top: 35),
        child: Column(
          children: [
            Center(child: Text("Scan Your ID",textAlign: TextAlign.center,style: TextStyle(fontSize: 20,fontWeight: FontWeight.w700,color: Colors.white),)),
            SizedBox(height: 80,),
            Image.asset(AppImages.idf,height: 193,width: 312,),
            SizedBox(height: 300,),
            Padding(
              padding: const EdgeInsets.only(right: 85),
              child: GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Scanid1()));
                  },
                  child: Image.asset(AppImages.cam,height: 58,width: 183,)),
            )
          ],
        ),
      )),
    );
  }
}
