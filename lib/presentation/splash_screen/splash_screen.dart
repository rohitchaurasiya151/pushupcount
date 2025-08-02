import 'package:flutter/material.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/presentation/splash_screen/controller/splash_screen_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SplashScreenController splashController =
      Get.put<SplashScreenController>(SplashScreenController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppStrings.splashTitle,
              style: TextStyleHelper.instance.headline34SemiBold.copyWith(
                color: appTheme.color051859,
                fontWeight: FontWeight.bold,
                fontSize: 46.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
