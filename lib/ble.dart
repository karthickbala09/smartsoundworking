import 'package:flutter/material.dart';
import 'package:headset_connection_event/headset_event.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:newss/navigation.dart';

class SmartSoundConnector extends StatefulWidget {
  const SmartSoundConnector({super.key});

  @override
  State<SmartSoundConnector> createState() => _SmartSoundConnectorState();
}

class _SmartSoundConnectorState extends State<SmartSoundConnector> {
  final _headsetPlugin = HeadsetEvent();
  HeadsetState? _headsetState;

  @override
  void initState() {
    super.initState();
    _initializeHeadsetListener();
  }

  Future<void> _initializeHeadsetListener() async {
    // Request permission (needed for Android 12+)
    await _headsetPlugin.requestPermission();

    // Get initial connection state
    _headsetPlugin.getCurrentState.then((value) {
      setState(() => _headsetState = value);
    });

    // Listen for headset connect/disconnect events
    _headsetPlugin.setListener((value) {
      setState(() => _headsetState = value);
    });
  }

  void _showConnectReminder() {
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        elevation: 16,
        child: Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purpleAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.headset_off, size: 60.h, color: Colors.white),
              SizedBox(height: 16.h),
              Text(
                "Connect Your Earbuds",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.h),
              Text(
                "Please connect your earbuds or headphones to continue.",
                style: TextStyle(color: Colors.white70, fontSize: 16.sp),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.deepPurple,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r)),
                  padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 12.h),
                ),
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "OK",
                  style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isConnected = _headsetState == HeadsetState.CONNECT;

    return Scaffold(
      backgroundColor: Colors.teal.shade200,
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isConnected ? Icons.headset : Icons.headset_off,
                size: 120.h,
                color: isConnected ? Colors.green : Colors.red,
              ),
              SizedBox(height: 20.h),
              Text(
                isConnected ? "Earbuds Connected" : "Not Connected",
                style: TextStyle(
                    fontSize: 26.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.h),
              Text(
                isConnected
                    ? "You are ready to start SMART SOUND"
                    : "Connect your earbuds to unlock features",
                style: TextStyle(fontSize: 16.sp, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40.h),

              // START BUTTON VISIBLE ONLY IF CONNECTED
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 50.w, vertical: 15.h),
                  backgroundColor:
                  isConnected ? Colors.green : Colors.grey.shade400,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r)),
                  elevation: isConnected ? 5 : 3,
                ),
                onPressed: isConnected
                    ? () {
                  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>Navigation()));
                }
                    : _showConnectReminder,
                child: Text(
                  "START",
                  style: TextStyle(

                   color: Colors.white ,
                      fontSize: 22.sp, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Placeholder for next page
class NextPage extends StatelessWidget {
  const NextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: Text(
          "Welcome to SMART SOUND Home Page!",
          style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
