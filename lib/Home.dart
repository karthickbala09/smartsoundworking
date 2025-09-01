import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newss/autopause/authopausescreen4.dart';
import 'package:newss/earmonitoring/screen.dart';
import 'package:newss/timer/newtimer.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.teal.shade200,
        elevation: 8,
        // shadowColor: Colors.red,
        toolbarHeight: 100.h,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(50.r),
            bottomRight: Radius.circular(50.r),
          ),
        ),
        centerTitle: true,
        title: Text(
          "SMART SOUND",
          style: TextStyle(
            color: Colors.black,
            fontStyle: FontStyle.italic,
            fontSize: 35.sp,
            letterSpacing: 1,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
          child: Column(
            children: [
              SizedBox(height: 30.h),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AutoPauseScreen()),
                  );
                },
                child: morderncontaier(
                  Icon(Icons.earbuds),
                  "QuickPause",
                  "Pauses instantly when you speak.",
                  Colors.red[400]!,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => TimerUIs()),
                  );
                },
                child: morderncontaier(
                  Icon(Icons.timer),
                  "ClockOut",
                  "Ends playback at the right time.",
                  Colors.blue[400]!,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EarScreen()),
                  );
                },
                child: morderncontaier(
                  Icon(Icons.health_and_safety_rounded),
                  "ToneCare",
                  "Maintains safe audio for your ears.",
                  Colors.greenAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget morderncontaier(Widget icon, String name, String dis, Color color) {
    return Stack(
      children: [
        Container(height: 140.h, width: double.infinity.w, color: Colors.white),
        Padding(
          padding: EdgeInsets.only(left: 28, top: 10, bottom: 10),
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(15.r),
            shadowColor: Colors.black,
            child: Container(
              height: 120.h,
              width: 300.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: 70.w),
                    child: Text("$name", style: TextStyle(fontSize: 20)),
                  ),
                  Divider(indent: 60, endIndent: 15),
                  Padding(
                    padding: EdgeInsets.only(left: 60.w),
                    child: Text(
                      "$dis",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 32,
          left: 0,
          child: Material(
            elevation: 10,
            borderRadius: BorderRadius.circular(15.r),
            shadowColor: color,

            child: Container(
              height: 80.h,
              width: 70.w,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: icon,
            ),
          ),
        ),
      ],
    );
  }
}
