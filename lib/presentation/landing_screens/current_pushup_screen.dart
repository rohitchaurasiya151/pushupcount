// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';
import 'package:parag_s_application/widgets/custom_text_field.dart';
import '../../core/app_export.dart';
import 'controller/landing_screen_controller.dart';
import 'goal_screen.dart';

class CurrentPushupScreen extends StatelessWidget {
  final controller = Get.find<LandingScreenController>();
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _pushupController = TextEditingController();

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
                  progressBar(1),
                  SizedBox(height: 40.h),
                  Text(
                    AppStrings.howManyPushups,
                    style: TextStyleHelper.instance.headline24SemiBold.copyWith(
                      fontWeight: FontWeight.bold,
                      color: appTheme.color051859,
                      fontSize: 28.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 190.h),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        CustomInputField(
                          fontSize: 30.sp,
                          textColor: appTheme.color09092F.withOpacity(0.3),
                          controller: _pushupController,
                          hintText: AppStrings.currentPushupHint,
                          keyboardType: TextInputType.number,
                          validator: (val) =>
                              controller.validateCurrentPushup(val!),
                        ),
                        Divider(),
                        SizedBox(height: 8.h),
                        Text(
                          AppStrings.pushupValidationMessage,
                          style: TextStyleHelper.instance.body14Medium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
            child: CustomMainButton(
              text: AppStrings.next,
              height: 65.h,
              showTrailingArrows: true,
              onTap: () {
                controller.currentPushup.value = _pushupController.text;

                Get.to(() => GoalScreen());
              },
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
        circle(true),
        SizedBox(width: 10.h),
        circle(false),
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
