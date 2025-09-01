import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:newss/ble.dart';
class Board3 extends StatelessWidget {
  const Board3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20.w), // responsive padding
          child: Column(
            children: [
              SizedBox(height: 40.h),

              /// Responsive Lottie animation
              SizedBox(
                height: 250.h,
                width: double.infinity,
                child: Lottie.asset("assets/Hearing.json"),
              ),

              SizedBox(height: 20.h),
              Text(
                "Protect your hearing, enjoy longer.",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                    fontSize: 28.sp, // re
                    color: Colors.white,
                    fontStyle: FontStyle.italic, // responsive font size
                ),
              ),

              SizedBox(height: 30.h),
              Text(
                "Monitor safe sound levels for healthy listening habits.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.white
                ),
              ),

              SizedBox(height: 120.h),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 5,
                  backgroundColor: Colors.white,
                  fixedSize: Size(140.w, 60.h), // responsive button
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(15.r),
                      topRight: Radius.circular(15.r),
                      bottomLeft: Radius.circular(15.r),
                    ),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>SmartSoundConnector()));

                },
                child: Text(
                  "Next",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 22.sp, // responsive text
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );;;
  }
}
