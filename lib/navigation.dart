import 'package:flutter/material.dart';
import 'package:newss/earmonitoring/screen.dart';
import 'package:newss/timer/newtimer.dart';

import 'Home.dart';
import 'autopause/authopausescreen4.dart';


class Navigation extends StatefulWidget {
  const Navigation({super.key});

  @override
  State<Navigation> createState() => _ApphomescreenState();
}

class _ApphomescreenState extends State<Navigation> {

  int _currentindex = 0;
  final List screens =[Home(),AutoPauseScreen(),TimerUIs(),EarScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,


      bottomNavigationBar: BottomNavigationBar(
          iconSize: 28,
          currentIndex: _currentindex,
          selectedItemColor: Colors.teal,
          unselectedItemColor: Colors.black38,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.grey[50],
          elevation: 5,
          onTap: (index){
            setState(() {
              _currentindex = index;
            });
         //   print("Current index: $_currentindex");


          },
          items:[
            BottomNavigationBarItem(icon: Icon(Icons.other_houses_sharp),label: "Home",),
            BottomNavigationBarItem(icon: Icon(Icons.earbuds),label: "QuickPause"),
            BottomNavigationBarItem(icon: Icon(Icons.timer),label: "ClockOut"),
            BottomNavigationBarItem(icon: Icon(Icons.health_and_safety_rounded),label: "ToneCare"),


          ]
      ),
      body: screens[_currentindex],


    );


  }
}
