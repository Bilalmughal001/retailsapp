import 'package:flutter/material.dart';
import '../AppColors/Colours.dart';
import '../AppImages/AppImages.dart';

class SuccessTransaction extends StatefulWidget {
  const SuccessTransaction({super.key});

  @override
  _SuccessTransactionState createState() => _SuccessTransactionState();
}

class _SuccessTransactionState extends State<SuccessTransaction> {
  // Reusable background circle
  Widget _buildCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: Center(
        child: Container(
          width: size * 0.6,
          height: size * 0.6,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.screencolor,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final topCircleSize = size.width * 0.7;
    final bottomCircleSize = size.width * 1.3;

    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: Stack(
        children: [
          // 🟢 Background Circles
          Positioned(
            top: size.height * 0.05,
            right: -topCircleSize * 0.5,
            child: _buildCircle(topCircleSize, AppColors.screencolor1),
          ),
          Positioned(
            bottom: -bottomCircleSize * 0.1,
            left: -bottomCircleSize * 0.3,
            child: _buildCircle(bottomCircleSize, AppColors.screencolor1),
          ),

          // 🔙 Back Button
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 46,
                    width: 46,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.primaryColor,
                        width: 1.5,
                      ),
                    ),
                    child: Icon(
                      Icons.arrow_back,
                      color: AppColors.primaryColor,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // 🔹 Main Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 📦 Container (Empty but same shape, size, and style)
                Container(
                  width: 340,
                  height: 460,
                  margin: const EdgeInsets.only(top: 35),
                  padding: const EdgeInsets.fromLTRB(20, 65, 20, 20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  // ⬜ Internal content removed — left intentionally empty
                  child: Column(
                    children: [
                      Text("Transaction Success",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600),),
                      Divider(),
                      Container(
                        height: 64,
                        width: 65,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(color: Colors.green,width: 3),
                          color: Colors.transparent
                        ),
                        child: Icon(Icons.check,color: Colors.green,size: 35,),
                      ),
                      SizedBox(height: 5,),
                      Text("Money Sent Successfully!",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w800),),
                      SizedBox(height: 5,),
                      RichText(
                        text: TextSpan(
                          text: 'You Send  ', // First part
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: '500.00 GMD',
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            TextSpan(
                              text: '  to Charlie Doe',
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10,),
                      Container(
                        height: 90,
                        width: 300,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey),
                          color: AppColors.Containerbackground
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Text("Transaction ID",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: Colors.grey),),
                                  Spacer(),
                                  Text("TX-8968979395",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),),
                                ],
                              ),
                              Divider(),
                              SizedBox(height: 5,),
                              Row(
                                children: [
                                  Text("New Local Balance",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: Colors.grey),),
                                  Spacer(),
                                  Text("GMD 118,492.50",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.primaryColor),),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height:60,),
                      Row(
                        children: [
                          Container(
                            height: 40,
                            width: 135,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.transparent,
                                border: Border.all(color: AppColors.primaryColor,)
                            ),
                            child: Center(
                              child: Text("Go to History",style: TextStyle(fontSize: 11,fontWeight: FontWeight.w600,color: AppColors.primaryColor),),
                            ),
                          ),
                          Spacer(),
                          Container(
                            height: 40,
                            width: 135,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: AppColors.primaryColor,
                                border: Border.all(color: AppColors.primaryColor,)
                            ),
                            child: Center(
                              child: Text("Send More Money",style: TextStyle(fontSize: 11,fontWeight: FontWeight.w600,color: Colors.white),),
                            ),
                          )
                        ],
                      )

                    ],
                  ),
                ),

                const SizedBox(height: 35),

                // 🔘 Single Primary Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child:Container(
                      height: 49,
                      width: 345,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.primaryColor),
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.transparent
                      ),
                      child: Center(child: Text("Back To Home",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w700,color: AppColors.primaryColor),)),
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
}
