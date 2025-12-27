import 'package:flutter/material.dart';

import '../../AppImages/AppImages.dart';
import 'confirmidentity.dart';

class Facescan extends StatefulWidget {
  const Facescan({super.key});

  @override
  State<Facescan> createState() => _FacescanState();
}

class _FacescanState extends State<Facescan> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: GestureDetector(
    onTap: (){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>ConfirmIdentity()));
    },
    child: Image.asset(AppImages.facescan)),
    );
  }
}
