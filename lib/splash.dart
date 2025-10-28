import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

// import 'package:animated_text_kit/animated_text_kit.dart';


class splash extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    // Check login status once the splash screen is displayed
    WidgetsBinding.instance.addPostFrameCallback((_) async {



      // Delay to show splash screen for a few seconds
      Future.delayed(Duration(seconds:3), ()
      {
        if (Get.currentRoute == '/') {
          Get.offNamed('/route');
        }
      }
      );
    }
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Center(
            //   child: Lottie.asset('assets/splash/cropmentorsplash.json',
            //
            //       width:200, height: 200),
            // ),

            Image.asset("assets/logo/logo.png",width: 400,height: 400,)


          ],
        ),
      ),
    );
  }
}