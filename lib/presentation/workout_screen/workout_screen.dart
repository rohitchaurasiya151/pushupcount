// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/core/utils/app_snackbar.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/presentation/landing_screens/controller/landing_screen_controller.dart';
import 'package:parag_s_application/presentation/workout_screen/controller/workout_controller.dart';
import 'package:parag_s_application/presentation/workout_screen/widgets/custom_workout_set_card.dart';
import 'package:parag_s_application/widgets/custom_appBar.dart';
import 'package:parag_s_application/widgets/custom_dailog.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';

class WorkoutScreen extends StatelessWidget {
  final WorkoutController controller = Get.put(WorkoutController());
  final LandingScreenController landingScreenController =
      Get.put(LandingScreenController());

  WorkoutScreen({super.key}) {
    controller.selectSet(0);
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.h),
            Obx(() => Text(
                  "${AppStrings.workout} ${controller.selectedSetIndex.value + 1} ${AppStrings.ofWeek} ${controller.currentWeek.value}",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: appTheme.gray500,
                  ),
                )),
            SizedBox(height: 10.h),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.zero,
                itemCount: controller.totalSets,
                shrinkWrap: true,
                separatorBuilder: (context, index) => SizedBox(height: 6.h),
                itemBuilder: (context, index) {
                  return Obx(() => CustomWorkoutSetCard(
                        setNumber: index + 1,
                        reps: controller.reps,
                        isExpanded: controller.isExpanded(index),
                        isSelected: controller.isSelected(index),
                        onTap: () {
                          if (!controller.isTodayWorkoutDay) {
                            AppSnackbar().showError(
                              "${AppStrings.todayIsNotWorkoutDay} ${controller.nextWorkoutDay}",
                            );
                            return;
                          }

                          if (controller.isTodayWorkoutCompleted.value) {
                            AppSnackbar().showError(
                              "${AppStrings.todaysWorkoutComplete} ${controller.nextWorkoutDay}",
                            );
                            return;
                          }

                          controller.selectSet(index);
                        },
                        onRadioTap: () {
                          if (!controller.isCompleted(index)) {
                            controller.completeSet(index).then((_) {
                              if (controller.isCompleted(index)) {
                                if (controller.isTodayWorkoutDay &&
                                    !controller.isTodayWorkoutCompleted.value) {
                                  CustomDialog.show(
                                    isExtraText: false,
                                    btn1textColor: appTheme.white,
                                    btn1Color: appTheme.blue600,
                                    context: context,
                                    title:
                                        AppStrings.setCompleteTitle(index + 1),
                                    subTitle: AppStrings.setCompleteSubtitle(
                                        int.parse(landingScreenController
                                            .calculateSetReps(index + 1)
                                            .toString())),
                                    semiSubTitle:
                                        AppStrings.setCompleteSemiSubtitle,
                                    buttonOneText: (index + 1) <
                                            controller.totalSets
                                        ? '${AppStrings.startSet} ${(index + 1) + 1}'
                                        : '${AppStrings.finishWorkout}',
                                    buttonTwoText: AppStrings.cancel,
                                    onPrimaryButtontap: () {
                                      if ((index + 1) < controller.totalSets) {
                                        controller.selectSet((index + 1));
                                      } else {
                                        Get.back();
                                      }
                                      Get.back();
                                    },
                                    onSecondaryButtonTap: () {
                                      Get.back();
                                    },
                                  );
                                }
                              }
                            });
                          }
                        },
                      ));
                },
              ),
            ),
            SizedBox(height: 23.h),
            Obx(() => CustomMainButton(
                  height: 55.h,
                  textSize: 18,
                  text: AppStrings.markWorkoutComplete,
                  textColor: appTheme.white,
                  buttonColor: controller.isWorkoutComplete &&
                          controller.isTodayWorkoutDay &&
                          !controller.isTodayWorkoutCompleted.value
                      ? appTheme.colorFF2563
                      : appTheme.colorFF2563.withOpacity(0.3),
                  onTap: () async {
                    if (!controller.isTodayWorkoutDay) {
                      AppSnackbar().showError(
                        "${AppStrings.todayIsNotWorkoutDay} ${controller.nextWorkoutDay}day",
                      );
                      return;
                    }

                    if (controller.isTodayWorkoutCompleted.value) {
                      AppSnackbar().showError(
                        "${AppStrings.todaysWorkoutComplete} ${controller.nextWorkoutDay}day",
                      );
                      return;
                    }

                    if (controller.isWorkoutComplete) {
                      await controller.finishDay();
                    } else {
                      AppSnackbar().showError("${AppStrings.completeAllSet}");
                    }
                  },
                  isEnabled: controller.isWorkoutComplete &&
                      controller.isTodayWorkoutDay &&
                      !controller.isTodayWorkoutCompleted.value,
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
