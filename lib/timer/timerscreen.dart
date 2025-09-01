
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:numberpicker/numberpicker.dart';
import 'package:flutter/services.dart'; // for haptics

class TimerUI extends StatefulWidget {
  const TimerUI({super.key});

  @override
  State<TimerUI> createState() => _TimerUIState();
}

class _TimerUIState extends State<TimerUI> {
  int hour = 0;
  int minutes = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Timer"),
        automaticallyImplyLeading: true,),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column( // 👈 whole body is a column
            children: [
              Material(
                elevation: 5,
                borderRadius: BorderRadius.circular(15.r),
                child: Container(
                  height: 250.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(20.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // Hour Picker
                            NumberPicker(
                              haptics: true,
                              infiniteLoop: true,
                              minValue: 0,
                              maxValue: 23,
                              value: hour,
                              onChanged: (value) {
                                setState(() => hour = value);
                                HapticFeedback
                                    .mediumImpact(); // stronger feedback
                              },
                              selectedTextStyle: TextStyle(
                                fontSize: 40.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.r),
                                border: Border.all(color: Colors.white),
                              ),
                              textStyle: TextStyle(
                                color: Colors.black,
                                fontSize: 20.sp,
                              ),
                            ),

                            // Minute Picker
                            NumberPicker(
                              haptics: true,
                              infiniteLoop: true,
                              minValue: 0,
                              maxValue: 59,
                              value: minutes,
                              onChanged: (value) {
                                setState(() => minutes = value);
                                HapticFeedback.mediumImpact();
                              },
                              selectedTextStyle: TextStyle(
                                fontSize: 40.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.r),
                                border: Border.all(color: Colors.white),
                              ),
                              textStyle: TextStyle(
                                color: Colors.black,
                                fontSize: 20.sp,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Labels
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text('Hour', style: TextStyle(
                              fontSize: 20.sp, color: Colors.white)),
                          Text('Minutes', style: TextStyle(
                              fontSize: 20.sp, color: Colors.white)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 30.h),

              // Example Start Button

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [

                  Material(
                    elevation: 5,
                    borderRadius: BorderRadius.circular(12.r),
                    child: Container(
                      height: 100.h,
                      width: 100.w,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("10"),
                          Text("Minutes")
                        ],
                      ),

                    ),
                  ),

                  Material(
                    elevation: 5,
                    borderRadius: BorderRadius.circular(12.r),
                    child: Container(
                      height: 100.h,
                      width: 100.w,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("15"),
                          Text("Minutes")
                        ],
                      ),

                    ),
                  ),

                  Material(
                    elevation: 5,
                    borderRadius: BorderRadius.circular(12.r),
                    child: Container(
                      height: 100.h,
                      width: 100.w,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("30"),
                          Text("Minutes")
                        ],
                      ),

                    ),
                  )
                ],
              ),
              SizedBox(height: 40.h,),
              ElevatedButton(onPressed: () {},
                child: Text("Start", style: TextStyle(fontSize: 25.sp),),
                style: ElevatedButton.styleFrom(
                    elevation: 10,
                    shadowColor: Colors.black,
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.deepOrangeAccent,
                    minimumSize: Size(200.w, 60.h)
                ),


              ),

            ],
          ),
        ),
      ),
    );
  }
}