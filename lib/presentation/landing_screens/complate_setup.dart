import 'package:flutter/material.dart';
 import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/routes/pages.dart';
import 'package:parag_s_application/service/hive_service.dart';
import 'package:parag_s_application/widgets/custom_image_view.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';
import '../../core/app_export.dart';
import 'controller/landing_screen_controller.dart';

class ComplateSetupScreen extends StatelessWidget {
  final LandingScreenController controller =
      Get.find<LandingScreenController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.h),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomImageView(imagePath: ImageConstant.complateSetup,  height: 200.h,),
                     
                    SizedBox(height: 25.h),
                    Text(
                      AppStrings.youAreAllSet,
                      textAlign: TextAlign.center,
                      style:
                          TextStyleHelper.instance.headline24SemiBold.copyWith(
                        color: appTheme.color1F2F67,
                        fontWeight: FontWeight.w800,
                        fontSize: 34.sp,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      AppStrings.yourPersonalizedPlan,
                      textAlign: TextAlign.center,
                      style: TextStyleHelper.instance.body14Medium.copyWith(
                          color: appTheme.color7C7C7C,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: 24.h),
              child: CustomMainButton(
                text: AppStrings.finish,
                height: 55.h,
                showTrailingArrows: true,
                onTap: () async {
                  // Get.offAllNamed(Routes.mainWrapper); 
                  await HiveService.instance.setOnboardingCompleted(true);
                  Get.offAllNamed(Routes.mainWrapper);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
