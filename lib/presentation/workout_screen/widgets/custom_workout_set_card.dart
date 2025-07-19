// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/presentation/landing_screens/controller/landing_screen_controller.dart';
import 'package:parag_s_application/presentation/workout_screen/controller/workout_controller.dart';

class CustomWorkoutSetCard extends StatelessWidget {
  final int setNumber;
  final int reps;
  final bool isExpanded;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onRadioTap;

  const CustomWorkoutSetCard({
    Key? key,
    required this.setNumber,
    required this.reps,
    required this.isExpanded,
    required this.isSelected,
    required this.onTap,
    required this.onRadioTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<WorkoutController>();
    final landingScreenController = Get.put(LandingScreenController());

    // final isCompleted = controller.isCompleted(setNumber - 1);
    return Obx(
      () {
        final isCompleted = controller.isCompleted(setNumber - 1);
        return Card(
          elevation: 0,
          color: isExpanded
              ? appTheme.colorA7D2FE.withOpacity(0.3)
              : appTheme.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.sp),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(12.sp),
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.all(16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Set $setNumber: ',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? appTheme.black
                                  : appTheme.black.withOpacity(0.6),
                            ),
                          ),
                          Text(
                            '${landingScreenController.currentPushup.value.toString()} Reps',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: appTheme.color7C7C7C.withOpacity(0.5),
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: onRadioTap,
                        child: Icon(
                          isCompleted
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          color: isCompleted
                              ? appTheme.blue600
                              : appTheme.color7C7C7C.withOpacity(0.5),
                          size: 24.sp,
                        ),
                      ),
                    ],
                  ),
                  if (isExpanded) ...[
                    SizedBox(height: 12.h),
                    Center(
                      child: Lottie.asset(
                        ImageConstant.pushUplottie,
                        width: 200.w,
                        height: 200.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
