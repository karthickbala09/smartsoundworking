import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newss/boarding/board2.dart';

class Board1 extends StatelessWidget {
  const Board1({super.key});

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
                child: Lottie.asset("assets/Headsett!.json"),
              ),

              SizedBox(height: 20.h),
              Text(
                "Welcome to SMART SOUND",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 28.sp,
                  color: Colors.white,
                  fontStyle: FontStyle.italic,// responsive font size
                ),
              ),

              SizedBox(height: 30.h),
              Text(
                "Smart listening, smarter life. Connect your earbuds and unlock powerful features.",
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
                  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>Board2()));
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
    );
  }
}
