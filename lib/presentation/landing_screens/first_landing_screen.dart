import 'package:flutter/material.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/presentation/landing_screens/controller/landing_screen_controller.dart';
import 'package:parag_s_application/routes/pages.dart';
import 'package:parag_s_application/widgets/custom_image_view.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';
import '../../core/app_export.dart';

class FirstLandingScreen extends StatelessWidget {
  FirstLandingScreen({super.key});

  final LandingScreenController splashController =
      Get.put<LandingScreenController>(LandingScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.h),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height / 7.5),
                    Padding(
                      padding:   EdgeInsets.symmetric(horizontal: 8.w),
                      child:
                      CustomImageView(imagePath: ImageConstant.imgpushUpCartoon,),
                       
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      AppStrings.welcomeToPushUpPal,
                      textAlign: TextAlign.center,
                      style:
                          TextStyleHelper.instance.headline34SemiBold.copyWith(
                        color: appTheme.color051859,
                        fontWeight: FontWeight.bold,
                        fontSize: 38.sp,
                      ),
                    ),
                    SizedBox(height: 15.h),
                    Text(
                      AppStrings.buildStrengthAndTrack,
                      textAlign: TextAlign.center,
                      style: TextStyleHelper.instance.title20SemiBold.copyWith(
                        color: appTheme.color7C7C7C,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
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
                },
                showTrailingArrows: true,
                text: AppStrings.getStarted,
                height: 55.h,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
