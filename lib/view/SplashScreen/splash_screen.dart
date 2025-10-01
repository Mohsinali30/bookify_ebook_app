import 'dart:async';

import 'package:flutter/material.dart';

import '../Home_Screen/home_explore_screen.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 1),(){
      Navigator.pushNamed(context, 'HomeAndExplore_Screen');
    }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
          Center(child: Image(image: AssetImage("assets/images/logo.png"))),

      ],
    );
  }
}
