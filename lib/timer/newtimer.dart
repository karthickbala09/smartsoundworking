import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newss/timer/stopwatchUI.dart';
import 'package:numberpicker/numberpicker.dart';
import 'package:flutter/services.dart';
// for haptics & method channel
import 'dart:async';

// Native platform channel
const platform = MethodChannel('com.smartsound.timer/alarm');

class TimerUIs extends StatefulWidget {
  const TimerUIs({super.key});

  @override
  State<TimerUIs> createState() => _TimerUIState();
}

class _TimerUIState extends State<TimerUIs> {
  int hour = 0;
  int minutes = 0;
  bool _isScheduled = false;
  DateTime? _scheduledAt;

  // Schedule alarm
  Future<void> _scheduleAlarm() async {
    final totalSeconds = hour * 3600 + minutes * 60;
    if (totalSeconds <= 0) {
      _showSnack("Please set a valid duration (min 1 min).");
      return;
    }

    try {
      final now = DateTime.now();
      final triggerMillis =
          now
              .add(Duration(seconds: totalSeconds))
              .millisecondsSinceEpoch;

      await platform.invokeMethod('scheduleAlarm', <String, dynamic>{
        'triggerAtMillis': triggerMillis,
        'title': 'SMART SOUND – Timer ended',
        'message': 'Time is up. Playback paused for safe listening.'
      });

      setState(() {
        _isScheduled = true;
        _scheduledAt = DateTime.fromMillisecondsSinceEpoch(triggerMillis);
      });

      _showSnack("Timer scheduled");
    } on PlatformException catch (e) {
      _showSnack("Failed to schedule alarm: ${e.message}");
    }
  }

  // Cancel alarm
  Future<void> _cancelAlarm() async {
    try {
      await platform.invokeMethod('cancelAlarm');
      setState(() {
        _isScheduled = false;
        _scheduledAt = null;
      });
      _showSnack("Timer cancelled");
    } on PlatformException catch (e) {
      _showSnack("Failed to cancel: ${e.message}");
    }
  }

  void _showSnack(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  // Quick set helper
  void _quickSetMinutes(int quickMinutes) {
    final h = quickMinutes ~/ 60;
    final m = quickMinutes % 60;

    // Schedule alarm
    _scheduleAlarm();

    // Navigate to Stopwatch with this time
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            Stopwatchui(
              hour: h,
              minutes: m,
              oncancel: _cancelAlarm, // Pass cancel function
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheduledText = _isScheduled && _scheduledAt != null
        ? 'Scheduled at ${_scheduledAt!.hour.toString().padLeft(
        2, '0')}:${_scheduledAt!.minute.toString().padLeft(
        2, '0')}:${_scheduledAt!.second.toString().padLeft(2, '0')}'
        : 'No timer scheduled';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Timer"),
        automaticallyImplyLeading: true,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            children: [
              // Timer picker card
              Material(
                elevation: 5,
                borderRadius: BorderRadius.circular(15.r),
                child: Container(
                  height: 250.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.red[400],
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
                          Text('HH',
                              style: TextStyle(
                                  fontSize: 20.sp, color: Colors.white)),
                          Text('MM',
                              style: TextStyle(
                                  fontSize: 20.sp, color: Colors.white)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 30.h),

              // Quick time buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _quickButton("10", "Minutes", 10),
                  _quickButton("15", "Minutes", 15),
                  _quickButton("30", "Minutes", 30),
                ],
              ),

              SizedBox(height: 40.h),

              // Start button
              ElevatedButton(
                onPressed: (hour == 0 && minutes == 0)
                    ? null
                    : _isScheduled
                    ? null
                    : () {
                  _scheduleAlarm(); // your existing logic
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>
                        Stopwatchui(oncancel: _cancelAlarm,
                          hour: hour,
                          minutes: minutes,)),
                  );
                },
                style: ElevatedButton.styleFrom(
                  elevation: 10,
                  shadowColor: Colors.black,
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.red[400],
                  minimumSize: Size(200.w, 60.h),
                ),
                child: Text("START", style: TextStyle(fontSize: 25.sp)),
              ),

              SizedBox(height: 20.h),

              // Cancel button
              /*   ElevatedButton(
                onPressed: _isScheduled ? _cancelAlarm : null,
                style: ElevatedButton.styleFrom(
                  elevation: 5,
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.redAccent,
                  minimumSize: Size(150.w, 50.h),
                ),
                child: const Text("Cancel Timer"),
              ),

              SizedBox(height: 30.h),

              Text(scheduledText, style: const TextStyle(fontSize: 16)),
              */

            ],
          ),
        ),
      ),
    );
  }

  // helper widget for quick buttons
  Widget _quickButton(String bigText, String smallText, int quickMinutes) {
    return InkWell(
      onTap: () {
        final h = quickMinutes ~/ 60;
        final m = quickMinutes % 60;

        // Update state (optional)
        setState(() {
          hour = h;
          minutes = m;
        });

        // Schedule the alarm
        _scheduleAlarm();

        // Navigate to Stopwatch with correct values
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                Stopwatchui(
                  oncancel: _cancelAlarm,
                  hour: h,
                  minutes: m,
                ),
          ),
        );
      },
      child: Material(
        elevation: 5,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          height: 100.h,
          width: 100.w,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: Colors.red[400]!,
              width: 1.0.w
            ),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(bigText, style: TextStyle(fontSize: 25.sp,color: Colors.red[400])),
              Text(smallText),
            ],
          ),
        ),
      ),
    );
  }
}
// perfectly working with the UI and Logic
