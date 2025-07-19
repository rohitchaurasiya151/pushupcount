// // ignore_for_file: deprecated_member_use

// import 'package:flutter/material.dart';
// import 'package:parag_s_application/core/app_export.dart';
// import 'package:parag_s_application/core/utils/app_string.dart';
// import 'package:parag_s_application/presentation/workout_screen/widgets/custom_workout_set_card.dart';
// import 'package:parag_s_application/widgets/custom_appBar.dart';
// import 'package:parag_s_application/widgets/custom_dailog.dart';
// import 'package:parag_s_application/widgets/custom_main_button.dart';
// import 'controller/workout_controller.dart';

// class WorkoutScreen extends StatelessWidget {
//   final WorkoutController controller = Get.put(WorkoutController());

//   WorkoutScreen({super.key}) {
//     controller.selectSet(0);
//   }

//   void showSetCompletionDialog(BuildContext context, int setNumber) {
//     CustomDialog.show(
//       isExtraText: false,
//       btn1textColor: appTheme.white,
//       btn1Color: appTheme.blue600,
//       context: context,
//       title: AppStrings.setCompleteTitle(setNumber),
//       subTitle: AppStrings.setCompleteSubtitle,
//       semiSubTitle: AppStrings.setCompleteSemiSubtitle,
//       buttonOneText: setNumber < controller.totalSets
//           ? 'Start Set ${setNumber + 1}'
//           : AppStrings.finishWorkout,
//       buttonTwoText: AppStrings.cancel,
//       onPrimaryButtontap: () {
//         if (setNumber < controller.totalSets) {
//           controller.selectSet(setNumber);
//         } else {
//           Get.back();
//         }
//       },
//       onSecondaryButtonTap: () {
//         if (setNumber == controller.totalSets) {
//           controller.completedSets[setNumber - 1] = true;
//           controller.update();
//         }
//         Get.back();
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: appTheme.colorF9FAFB,
//       appBar: CustomAppBar(
//         title: AppStrings.todaysWorkout,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(height: 10.h),
//             Text(
//               AppStrings.workoutWeekProgress,
//               style: TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//                 color: appTheme.gray500,
//               ),
//             ),
//             SizedBox(height: 10.h),
//             Expanded(
//               child: ListView.separated(
//                 padding: EdgeInsets.zero,
//                 itemCount: controller.totalSets,
//                 shrinkWrap: true,
//                 separatorBuilder: (context, index) => SizedBox(height: 6.h),
//                 itemBuilder: (context, index) {
//                   return Obx(() => CustomWorkoutSetCard(
//                         setNumber: index + 1,
//                         reps: controller.reps,
//                         isExpanded: controller.isExpanded(index),
//                         isSelected: controller.isSelected(index),
//                         onTap: () {
//                           controller.selectSet(index);
//                         },
//                         onRadioTap: () {
//                           if (!controller.isCompleted(index)) {
//                             controller.completeSet(index).then((_) {
//                               if (controller.isCompleted(index)) {
//                                 showSetCompletionDialog(context, index + 1);
//                               }
//                             });
//                           }
//                         },
//                         // onRadioTap: () {
//                         //   if (!controller.isCompleted(index)) {
//                         //     controller.completeSet(index).then((_) {
//                         //       showSetCompletionDialog(context, index + 1);
//                         //     });
//                         //   }
//                         // },
//                       ));
//                 },
//               ),
//             ),
//             SizedBox(height: 23.h),
//             Obx(() => CustomMainButton(
//                   height: 60.h,
//                   textSize: 18,
//                   text: AppStrings.markWorkoutComplete,
//                   textColor: appTheme.white,
//                   buttonColor: controller.isWorkoutComplete
//                       ? appTheme.colorFF2563
//                       : appTheme.colorFF2563.withOpacity(0.3),
//                   onTap: () {
//                     if (controller.isWorkoutComplete) {}
//                   },
//                   isEnabled: controller.isWorkoutComplete,
//                 )),
//             SizedBox(height: 14.h),
//             Center(
//               child: Text(
//                 AppStrings.restBetweenSets,
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                   color: appTheme.color7C7C7C,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/presentation/workout_screen/controller/workout_controller.dart';
import 'package:parag_s_application/presentation/workout_screen/widgets/custom_workout_set_card.dart';
import 'package:parag_s_application/widgets/custom_appBar.dart';
import 'package:parag_s_application/widgets/custom_dailog.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';

import '../../core/app_export.dart';

class WorkoutScreen extends StatelessWidget {
  final WorkoutController controller = Get.put(WorkoutController());

  WorkoutScreen({super.key}) {
    controller.selectSet(0);
  }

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
          ? 'Start Set ${setNumber + 1}'
          : AppStrings.finishWorkout,
      buttonTwoText: AppStrings.cancel,
      onPrimaryButtontap: () {
        if (setNumber < controller.totalSets) {
          controller.selectSet(setNumber);
        } else {
          controller.finishWorkout();
          Get.back();
        }
        Get.back();
      },
      onSecondaryButtonTap: () {
        Get.back();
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.h),
            Obx(() => Text(
                  controller.workoutWeekProgress,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: appTheme.gray500,
                  ),
                )),

            // Text(
            //   controller.workoutWeekProgress,
            //   style: TextStyle(
            //     fontSize: 14,
            //     fontWeight: FontWeight.w500,
            //     color: appTheme.gray500,
            //   ),
            // ),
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
                          controller.selectSet(index);
                        },
                        onRadioTap: () {
                          if (!controller.isCompleted(index)) {
                            controller.completeSet(index).then((_) {
                              if (controller.isCompleted(index)) {
                                showSetCompletionDialog(context, index + 1);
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
                  buttonColor: controller.isWorkoutComplete
                      ? appTheme.colorFF2563
                      : appTheme.colorFF2563.withOpacity(0.3),
                  onTap: () {
                    if (controller.isWorkoutComplete) {}
                  },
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
