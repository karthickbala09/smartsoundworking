import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class Stopwatchui extends StatefulWidget {
  final VoidCallback oncancel;
  final int hour;
  final int minutes;

  const Stopwatchui({
    super.key,
    required this.oncancel,
    required this.hour,
    required this.minutes,
  });

  @override
  State<Stopwatchui> createState() => _StopwatchuiState();
}

class _StopwatchuiState extends State<Stopwatchui> {
  late Duration remainingTime;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Start with the passed time
    remainingTime = Duration(hours: widget.hour, minutes: widget.minutes);
    _startCountdown();
  }
  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTime.inSeconds > 0) {
        setState(() {
          remainingTime -= const Duration(seconds: 1);
        });
      } else if(widget.hour==0&&widget.minutes==0) {
        _timer?.cancel();
        widget.oncancel();
        // Cancel the alarm when timer finishes

        // When time is finished, move back
        Navigator.pop(context);
      }
    });
  }


  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String twoDigits(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final hours = twoDigits(remainingTime.inHours);
    final minutes = twoDigits(remainingTime.inMinutes.remainder(60));
    final seconds = twoDigits(remainingTime.inSeconds.remainder(60));

    return Scaffold(
      backgroundColor: Colors.red[400],
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 80.h),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: 300.h,
                  width: double.infinity,
                  child: Lottie.asset("assets/soundwave.json"),
                ),
                Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(hours,
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 45.sp,color: Colors.white)),
                      Text(":",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 45.sp,color: Colors.white)),
                      Text(minutes,
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 45.sp,color: Colors.white)),
                      Text(":",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 45.sp,color: Colors.white)),
                      Text(seconds,
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 45.sp,color: Colors.white)),
                    ],
                  ),
                )
              ],
            ),
            SizedBox(height: 60.h),
            ElevatedButton(
              onPressed: () {
                widget.oncancel();
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.red[400],
                elevation: 8,
                backgroundColor: Colors.white,
                minimumSize: Size(150.w, 60.h),
              ),
              child:  Text("Cancel",style: TextStyle(fontSize: 22.sp,fontWeight: FontWeight.bold),),
            ),
          ],
        ),
      ),
    );
  }
}
