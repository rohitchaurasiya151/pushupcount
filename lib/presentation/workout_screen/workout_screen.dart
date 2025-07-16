// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/presentation/workout_screen/widgets/custom_workout_card.dart';
import 'package:parag_s_application/widgets/custom_appBar.dart';
import 'package:parag_s_application/widgets/custom_dailog.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';
import 'controller/workout_controller.dart';

class WorkoutScreen extends StatelessWidget {
  final WorkoutController controller = Get.put(WorkoutController());
  void showSetCompletionDialog(BuildContext context, int setNumber) {
    CustomDialog.show(
      isExtraText: false,
      btn1textColor: appTheme.white,
      btn1Color: appTheme.blue600,
      context: context,
      title: AppStrings.setCompleteTitle(setNumber),
      subTitle: AppStrings.setCompleteSubtitle,
      semiSubTitle: AppStrings.setCompleteSemiSubtitle,
      buttonOneText: setNumber < controller.totalSets
          ? AppStrings.startNextSet(setNumber)
          : AppStrings.finishWorkout,
      buttonTwoText: AppStrings.cancel,
      onButtonOneTap: () {
        controller.selectSet(setNumber + 1);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      appBar: CustomAppBar(
        title: AppStrings.todaysWorkout,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 10.h,
            ),
            Text(
              AppStrings.workoutWeekProgress,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: appTheme.gray500,
              ),
            ),
            SizedBox(height: 10.h),
            ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: controller.totalSets,
              shrinkWrap: true,
              separatorBuilder: (context, index) => SizedBox(height: 6.h),
              itemBuilder: (context, index) {
                return Obx(() => Column(
                      children: [
                        SetCard(
                          setNumber: index + 1,
                          reps: controller.reps,
                          isExpanded: controller.isExpanded(index),
                          isSelected: controller.isSelected(index),
                          onTap: () {
                            final previousIndex =
                                controller.selectedSetIndex.value;
                            controller.selectSet(index);

                            if (previousIndex >= 0 && index > previousIndex) {
                              showSetCompletionDialog(
                                  context, previousIndex + 1);
                            }
                          },
                        ),
                      ],
                    ));
              },
            ),
            SizedBox(height: 23.h),
            Obx(() => CustomMainButton(
                  height: 60.h,
                  textSize: 18,
                  text: AppStrings.markWorkoutComplete,
                  textColor: appTheme.white,
                  buttonColor: appTheme.colorFF2563.withOpacity(0.3),
                  onTap: () {},
                  isEnabled: controller.isWorkoutComplete,
                )),
            SizedBox(height: 14.h),
            Center(
              child: Text(
                AppStrings.restBetweenSets,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: appTheme.color7C7C7C,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
