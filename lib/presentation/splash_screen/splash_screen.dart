import 'package:flutter/material.dart';
 import 'package:parag_s_application/core/app_export.dart';
 
  import 'controller/splash_screen_controller.dart';

class SplashScreen extends GetView<SplashScreenController> {
    SplashScreen({super.key});
final SplashScreenController splashController =
      Get.put<SplashScreenController>(SplashScreenController());
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:
        Text("PushUp Pal",style: TextStyleHelper.instance.headline34SemiBold.copyWith(color: appTheme.color051859,fontWeight: FontWeight.bold,fontSize: 46.fSize)
        ,
),
      ),
    );
  }
}
