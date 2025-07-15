import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/presentation/workout_screen/widgets/custom_workout_card.dart';
import 'package:parag_s_application/widgets/custom_dailog.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';
import 'controller/workout_controller.dart';

class WorkoutScreen extends StatelessWidget {
  final WorkoutController controller = Get.put(WorkoutController());
void _showCompletionDialog(BuildContext context, int setNumber) {
  CustomDialog.show(
    context: context,
    title: "Set $setNumber Complete!",
    subTitle: "Great job on finishing 11 reps of push-ups! 💪",
    semiSubTitle:
        "You've unlocked the first step toward building strength and discipline.",
    buttonOneText: setNumber < controller.totalSets
        ? "Start Set ${setNumber + 1}"
        : "Finish Workout",
    buttonTwoText: "Cancel",
    onButtonOneTap: () {
      controller.selectSet(setNumber + 1);
    },
  );
}

  // void _showCompletionDialog(BuildContext context, int setNumber) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return Dialog(
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(18.sp),
  //         ),
  //         insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
  //         child: Padding(
  //           padding: EdgeInsets.all(18.sp),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text(
  //                 "Set $setNumber Complete!",
  //                 style: TextStyle(
  //                   fontSize: 18.sp,
  //                   fontWeight: FontWeight.w500,
  //                   color: Color(0xFF3B414D),
  //                 ),
  //               ),
  //               SizedBox(height: 8.h),
  //               Divider(color: Color(0xFFE5E7EB)),
  //               SizedBox(height: 16.h),
  //               Text(
  //                 "Great job on finishing 11 reps of push-ups! 💪",
  //                 textAlign: TextAlign.center,
  //                 style: TextStyle(
  //                   fontSize: 20.sp,
  //                   color: Color(0xFF1F2F67),
  //                   fontWeight: FontWeight.w600,
  //                   height: 1.5,
  //                 ),
  //               ),
  //               SizedBox(height: 16.h),
  //               Text(
  //                 "You've unlocked the first step toward building strength and discipline.",
  //                 textAlign: TextAlign.center,
  //                 style: TextStyle(
  //                   fontSize: 12.sp,
  //                   color: Color(0xFF818DA6),
  //                 ),
  //               ),
  //               SizedBox(height: 24.h),
  //               Column(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 children: [
  //                   CustomMainButton(
  //                     onTap: () {
  //                       Get.back();
  //                       controller.selectSet(setNumber + 1);
  //                     },
  //                     text: setNumber < controller.totalSets
  //                         ? "Start Set ${setNumber + 1}"
  //                         : "Finish Workout",
  //                   ),
  //                   SizedBox(height: 8.h),
  //                   CustomMainButton(
  //                     forceTap: true,
  //                     buttonColor: Color(0xFFFFFFFF),
  //                     textColor: Color(0xFF667085),
  //                     isEnabled: false, // Changed to true
  //                     textSize: 16.fSize,
  //                     onTap: () {
  //                       Get.back();
  //                     },
  //                     text: "Cancel",
  //                   ),
  //                 ],
  //               ),
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5E7EB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: false,
        title:   Text(
          "Today's Workout",
          style: TextStyle(
            fontSize: 24.fSize,
            color: Color(0xFF1F2F67),
            fontWeight: FontWeight.w600 ,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'WORKOUT 3 OF WEEK 2',
              style: TextStyle(
                fontSize: 14.fSize,
                color: Color(0xFF667085),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: controller.totalSets,
                separatorBuilder: (context, index) => SizedBox(height: 6.h),
                itemBuilder: (context, index) {
                  return Obx(() => SetCard(
                        setNumber: index + 1,
                        reps: controller.reps,
                        isExpanded: controller.isExpanded(index),
                        isSelected: controller.isSelected(index),
                        onTap: () {
                          final previousIndex =
                              controller.selectedSetIndex.value;
                          controller.selectSet(index);

                          if (previousIndex >= 0 && index > previousIndex) {
                            _showCompletionDialog(context, previousIndex + 1);
                          }
                        },
                      ));
                },
              ),
            ),
            Obx(() => CustomMainButton(
                  textSize: 18.fSize,
                  text: "Mark Workout Complete",
                  textColor: Color(0xFFFFFFFF),
                  buttonColor: Color(0xFF2563EB).withOpacity(0.3),
                  onTap: () {
                   },
                  isEnabled: controller.isWorkoutComplete,
                )),
            SizedBox(height: 12.h),
            Center(
              child: Text(
                'Rest 1-2 Mins Between Sets.',
                style: TextStyle(
                  fontSize: 14.fSize,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF7C7C7C),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
