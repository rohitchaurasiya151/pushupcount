// // ignore_for_file: deprecated_member_use

// import 'package:flutter/material.dart';
// import 'package:lottie/lottie.dart';
// import 'package:pushcount/core/app_export.dart';
// import 'package:pushcount/core/utils/app_snackbar.dart';
// import 'package:pushcount/presentation/landing_screens/controller/landing_screen_controller.dart';
// import 'package:pushcount/presentation/workout_screen/controller/workout_controller.dart';

// class CustomWorkoutSetCard extends StatelessWidget {
//   final int setNumber;
//   final int reps;
//   final bool isExpanded;
//   final bool isSelected;
//   final VoidCallback onTap;
//   final VoidCallback onRadioTap;

//   const CustomWorkoutSetCard({
//     Key? key,
//     required this.setNumber,
//     required this.reps,
//     required this.isExpanded,
//     required this.isSelected,
//     required this.onTap,
//     required this.onRadioTap,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<WorkoutController>();
//     final landingScreenController = Get.put(LandingScreenController());

//     return Obx(() {
//       final isCompleted = controller.isCompleted(setNumber - 1);
//       final isTodayCompleted = controller.isTodayWorkoutCompleted.value;
//       final isTodayWorkoutDay = controller.isTodayWorkoutDay;

//       return Card(
//         elevation: 0,
//         color:
//             isExpanded ? appTheme.colorA7D2FE.withOpacity(0.3) : appTheme.white,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16.sp),
//         ),
//         child: InkWell(
//           borderRadius: BorderRadius.circular(12.sp),
//           onTap: () {
//             if (!isTodayWorkoutDay) {
//               AppSnackbar().showError(
//                 "Today is not your workout day. Next workout is ${controller.nextWorkoutDay}",
//               );
//               return;
//             }

//             if (isTodayCompleted) {
//               AppSnackbar().showError(
//                 "Today's workout is already completed. Next workout is on ${controller.getFullDayName(controller.nextWorkoutDay)}",
//               );
//               return;
//             }

//             onTap();
//           },
//           child: Padding(
//             padding: EdgeInsets.all(16.h),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         Text(
//                           'Set $setNumber: ',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: isSelected
//                                 ? appTheme.black
//                                 : appTheme.black.withOpacity(0.6),
//                           ),
//                         ),
//                         Text(
//                           '${landingScreenController.calculateSetReps(setNumber).toString()} Reps',
//                           // '${landingScreenController.currentPushup.value.toString()} Reps',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: appTheme.color7C7C7C.withOpacity(0.5),
//                           ),
//                         ),
//                       ],
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         if (!controller.isTodayWorkoutDay) {
//                           AppSnackbar().showError(
//                             "Today is not your workout day. Next workout is ${controller.getFullDayName(controller.nextWorkoutDay)}",
//                           );
//                           return;
//                         }

//                         if (controller.isTodayWorkoutCompleted.value) {
//                           AppSnackbar().showError(
//                             "Today's workout is already completed. Next workout is on ${controller.getFullDayName(controller.nextWorkoutDay)}",
//                           );
//                           return;
//                         }

//                         onRadioTap();
//                       },
//                       child: Icon(
//                         isCompleted
//                             ? Icons.check_circle
//                             : Icons.radio_button_unchecked,
//                         color: isCompleted
//                             ? appTheme.blue600
//                             : appTheme.color7C7C7C.withOpacity(0.5),
//                         size: 24.sp,
//                       ),
//                     ),
//                   ],
//                 ),
//                 if (isExpanded) ...[
//                   SizedBox(height: 12.h),
//                   Center(
//                     child: Lottie.asset(
//                       ImageConstant.pushUplottie,
//                       width: 200.w,
//                       height: 200.h,
//                       fit: BoxFit.contain,
//                     ),
//                   ),
//                 ],
//               ],
//             ),
//           ),
//         ),
//       );
//     });
//   }
// }
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:pushcount/core/app_export.dart';
import 'package:pushcount/core/utils/app_snackbar.dart';
import 'package:pushcount/core/utils/app_string.dart';
import 'package:pushcount/core/utils/motivational_messages.dart';
import 'package:pushcount/presentation/landing_screens/controller/landing_screen_controller.dart';
import 'package:pushcount/presentation/workout_screen/controller/workout_controller.dart';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:pushcount/core/app_export.dart';
import 'package:pushcount/core/utils/app_snackbar.dart';
import 'package:pushcount/presentation/landing_screens/controller/landing_screen_controller.dart';
import 'package:pushcount/presentation/workout_screen/controller/workout_controller.dart';
import 'package:pushcount/widgets/custom_dailog.dart';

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

    return Obx(() {
      final isCompleted = controller.isCompleted(setNumber - 1);
      final isTodayCompleted = controller.isTodayWorkoutCompleted.value;
      final isTodayWorkoutDay = controller.isTodayWorkoutDay;

      return Card(
        elevation: 0,
        color:
            isExpanded ? appTheme.colorA7D2FE.withOpacity(0.3) : appTheme.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.sp),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12.sp),
          onTap: () {
            if (!isTodayWorkoutDay) {
              AppSnackbar().showError(
                "Today is not your workout day. Next workout is ${controller.nextWorkoutDay}",
              );
              return;
            }

            if (isTodayCompleted) {
              AppSnackbar().showError(
                "Today's workout is already completed. Next workout is on ${controller.getFullDayName(controller.nextWorkoutDay)}",
              );
              return;
            }

            onTap();
          },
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
                          '${landingScreenController.calculateSetReps(setNumber).toString()} Reps',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: appTheme.color7C7C7C.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        if (!isTodayWorkoutDay) {
                          AppSnackbar().showError(
                            "Today is not your workout day. Next workout is ${controller.getFullDayName(controller.nextWorkoutDay)}",
                          );
                          return;
                        }

                        if (isTodayCompleted) {
                          AppSnackbar().showError(
                            "Today's workout is already completed. Next workout is on ${controller.getFullDayName(controller.nextWorkoutDay)}",
                          );
                          return;
                        }

                        if (!isCompleted) {
                          CustomDialog.show(
                            isExtraText: false,
                            btn1textColor: appTheme.white,
                            btn1Color: appTheme.blue600,
                            context: context,
                            title: AppStrings.setCompleteTitle(setNumber),
                            subTitle: MotivationalMessages.getRandomPrimary(
                                int.parse(landingScreenController
                                    .calculateSetReps(setNumber)
                                    .toString())),
                            semiSubTitle:
                                MotivationalMessages.getRandomSecondary(),
                            buttonOneText: setNumber < controller.totalSets
                                ? '${AppStrings.startSet} ${setNumber + 1}'
                                : '${AppStrings.finishWorkout}',
                            buttonTwoText: AppStrings.cancel,
                            onPrimaryButtontap: () {
                              Get.back();
                              controller.completeSet(setNumber - 1).then((_) {
                                if (setNumber < controller.totalSets) {
                                  controller.selectSet(setNumber);
                                }
                              });
                            },
                            onSecondaryButtonTap: () {
                              Get.back();
                              // Don't complete the set if user cancels
                            },
                            showConfetti: setNumber >= controller.totalSets,
                          );
                        }
                      },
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
    });
  }
}
