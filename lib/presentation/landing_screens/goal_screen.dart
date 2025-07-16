// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/routes/pages.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';
import 'package:parag_s_application/widgets/custom_text_field.dart';
import '../../core/app_export.dart';
import 'controller/landing_screen_controller.dart';

class GoalScreen extends StatelessWidget {
  final controller = Get.find<LandingScreenController>();
  final TextEditingController _goalController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 48.h),
              child: Column(
                children: [
                  SizedBox(height: 10.h),
                  progressBar(2),
                  SizedBox(height: 40.h),
                  Text(
                    AppStrings.whatsYourGoal,
                    style: TextStyleHelper.instance.headline24SemiBold.copyWith(
                      fontWeight: FontWeight.bold,
                      color: appTheme.color051859,
                      fontSize: 28,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 190.h),
                  Column(
                    children: [
                      CustomInputField(
                        fontSize: 30.sp,
                        textColor: appTheme.color09092F,
                        controller: _goalController,
                        hintText: AppStrings.yourGoalHint,
                        keyboardType: TextInputType.number,
                        validator: (val) => controller.validateGoal(val!),
                      ),
                      Divider(),
                      SizedBox(height: 8.h),
                      Text(
                        AppStrings.goalValidationMessage,
                        style: TextStyleHelper.instance.body14Medium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Get.back(),
                  child: SvgPicture.asset(
                    ImageConstant.roundedBackArrow,
                    height: 65.h,
                    width: 65.w,
                  ),
                ),
                SizedBox(
                  width: 9.w,
                ),
                Expanded(
                  child: CustomMainButton(
                    text: AppStrings.continueText,
                    height: 65.h,
                    showTrailingArrows: true,
                    onTap: () {
                      controller.goalPushup.value = _goalController.text;
                      Get.toNamed(Routes.complateSetup);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget progressBar(int step) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        circle(step == 1),
        SizedBox(width: 10.h),
        circle(step == 2),
      ],
    );
  }

  Widget circle(bool active) {
    return Container(
      height: 8.h,
      width: 40.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.h),
        color: active ? appTheme.color2D4DCC : appTheme.colorC4D3F0,
      ),
    );
  }
}
