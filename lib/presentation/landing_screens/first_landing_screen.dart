import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:parag_s_application/presentation/landing_screens/controller/landing_screen_controller.dart';
import 'package:parag_s_application/routes/pages.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';
import '../../core/app_export.dart';

class FirstLandingScreen extends StatelessWidget {
  FirstLandingScreen({super.key});

  final LandingScreenController splashController =
      Get.put<LandingScreenController>(LandingScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.h),
          child: Column(
            children: [
              /// Main content scrollable
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 32.h),
                      Image.asset(
                        ImageConstant.imgpushUpCartoon,
                       ),
                      SizedBox(height: 24.h),
                      Text(
                        "Welcome to PushUp Pal!",
                        textAlign: TextAlign.center,
                        style: TextStyleHelper.instance.headline34SemiBold.copyWith(
                          color: appTheme.color051859,
                          fontWeight: FontWeight.bold,
                          fontSize: 36.fSize,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        "Build strength and track your progress,\none push-up at a time.",
                        textAlign: TextAlign.center,
                        style: TextStyleHelper.instance.title20SemiBold.copyWith(
                          color: appTheme.color7C7C7C,
                          fontWeight: FontWeight.bold,
                          fontSize: 16.fSize,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

               Padding(
                padding: EdgeInsets.only(bottom: 24.h),
                child: CustomMainButton(
                  onTap: () {
                    Get.toNamed(Routes.currentPushUpScreen);
                  },showTrailingArrows: true,
                  text: 'Get Started',
                  height: 60.h,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
