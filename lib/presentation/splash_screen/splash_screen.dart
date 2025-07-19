import 'package:flutter/material.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'controller/splash_screen_controller.dart';

class SplashScreen extends GetView<SplashScreenController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              AppStrings.splashTitle,
              style: TextStyleHelper.instance.headline34SemiBold.copyWith(
                color: appTheme.color051859,
                fontWeight: FontWeight.bold,
                fontSize: 46.sp,
              ),
            ),
            // SizedBox(height: 30.h),
            // Obx(() => controller.isLoading.value
            //     ? CircularProgressIndicator(
            //         color: appTheme.color2D4DCC,
            //         strokeWidth: 4.0,
            //       )
            //     : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}
