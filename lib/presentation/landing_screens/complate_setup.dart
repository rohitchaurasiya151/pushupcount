import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:parag_s_application/routes/pages.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';
import '../../core/app_export.dart';
import 'controller/landing_screen_controller.dart';

class ComplateSetupScreen extends StatelessWidget {
  final LandingScreenController controller = Get.find<LandingScreenController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.h),
          child: Column(
            children: [
              /// Center content takes available space
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        ImageConstant.complateSetup,
                        height: 200.h,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "You're All Set!",
                        textAlign: TextAlign.center,
                        style: TextStyleHelper.instance.headline24SemiBold.copyWith(
                          color: appTheme.color1F2F67,
                          fontWeight: FontWeight.bold,
                          fontSize: 28.fSize,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        "Your Personalized Plan Starts Now.",
                        textAlign: TextAlign.center,
                        style: TextStyleHelper.instance.body14Medium.copyWith(
                          color: appTheme.color7C7C7C,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            
              Padding(
                padding: EdgeInsets.only(bottom: 24.h),
                child: CustomMainButton(
                  text: "Finish",
                  height: 60.h,  showTrailingArrows: true,

                  onTap: () {
                    Get.offAllNamed(Routes.mainWrapper);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
