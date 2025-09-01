import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:newss/boarding/board3.dart';
class Board2 extends StatelessWidget {
  const Board2({super.key});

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
                height: 300.h,
                width: double.infinity,
                child: Lottie.asset("assets/speaker.json"),
              ),

              SizedBox(height: 20.h),
              Text(
                "Music that listens to you.",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 28.sp, // re
                  color: Colors.white,
                  fontStyle: FontStyle.italic// sponsive font size
                ),
              ),

              SizedBox(height: 30.h),
              Text(
                "Smart AutoPause stops playback when your name is called.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.white
                ),
              ),

              SizedBox(height: 70.h),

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
                  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>Board3()));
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
    );;
  }
}
