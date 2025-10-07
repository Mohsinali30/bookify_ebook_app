import 'dart:async';

import 'package:bookify_app_flutter/view_model/user_viewModel.dart';
import 'package:flutter/foundation.dart';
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
    Timer(Duration(seconds: 3),(){
      userCheckAuth(context);
    }
    );
  }

  void userCheckAuth(BuildContext context)async {
    UserViewModel getuserdata = UserViewModel();
    getuserdata.getuser().then((value) {
      if (value.token == 'null' || value.token == ' ') {
        Navigator.pushNamed(context, 'Login_Screen');
      } else {
         Navigator.pushNamed(context, 'HomeAndExplore_Screen');
      }
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        print(error.toString());
      }
    });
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
