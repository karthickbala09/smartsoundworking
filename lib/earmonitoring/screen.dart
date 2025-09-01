import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class EarScreen extends StatefulWidget {
  const EarScreen({super.key});

  @override
  State<EarScreen> createState() => _EarScreenState();
}

class _EarScreenState extends State<EarScreen> {
  String formattedDate = '';
  String year = ''; // ✅ Initialize with empty string

  @override
  void initState() {
    super.initState();
    DateTime now = DateTime.now();
    formattedDate = DateFormat('dd MMMM').format(now);
    year = DateFormat('yyyy').format(now);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 80.h,
        elevation: 8,
        backgroundColor: Colors.white,
        title: Column(
            children: [
              Padding(padding: EdgeInsets.only(left: 14,bottom: 5,top: 15),
                  child: Text("$formattedDate $year", style: TextStyle(fontSize: 12))),
              Text("Today",style: TextStyle(fontSize: 30.sp,fontWeight: FontWeight.bold),),
            ],
          ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
           
               SizedBox(height: 100.h,),

          ],
        ),
      ),
    );
  }
}
