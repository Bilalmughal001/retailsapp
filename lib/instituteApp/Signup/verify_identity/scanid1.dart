import 'package:flutter/material.dart';

import '../../AppImages/AppImages.dart';
import 'facescan.dart';

class Scanid1 extends StatefulWidget {
  const Scanid1({super.key});

  @override
  State<Scanid1> createState() => _Scanid1State();
}

class _Scanid1State extends State<Scanid1> {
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
            Image.asset(AppImages.idb,height: 193,width: 312,),
            SizedBox(height: 300,),
            Padding(
              padding: const EdgeInsets.only(right: 85),
              child: GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Facescan()));
                  },
                  child: Image.asset(AppImages.cam,height: 58,width: 183,)),
            )
          ],
        ),
      )),
    );
  }
}
