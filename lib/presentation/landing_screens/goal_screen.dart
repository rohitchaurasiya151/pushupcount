// // ignore_for_file: deprecated_member_use

// import 'package:flutter/material.dart';
// import 'package:parag_s_application/core/utils/app_string.dart';
// import 'package:parag_s_application/routes/pages.dart';
// import 'package:parag_s_application/widgets/custom_image_view.dart';
// import 'package:parag_s_application/widgets/custom_main_button.dart';
// import 'package:parag_s_application/widgets/custom_text_field.dart';
// import '../../core/app_export.dart';
// import 'controller/landing_screen_controller.dart';

// class GoalScreen extends StatelessWidget {
//   final controller = Get.find<LandingScreenController>();
//   final TextEditingController _goalController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: appTheme.colorF9FAFB,
//       body: Column(
//         children: [
//           Expanded(
//             child: SingleChildScrollView(
//               padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 48.h),
//               child: Column(
//                 children: [
//                   SizedBox(height: 30.h),
//                   progressBar(2),
//                   SizedBox(height: 40.h),
//                   Text(
//                     AppStrings.whatsYourGoal,
//                     style: TextStyleHelper.instance.headline24SemiBold.copyWith(
//                       fontWeight: FontWeight.w800,
//                       color: appTheme.color051859,
//                       fontSize: 28,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   SizedBox(height: 190.h),
//                   Column(
//                     children: [
//                       CustomInputField(
//                         fontSize: 30.sp,
//                         textColor: appTheme.color09092F.withOpacity(0.1),
//                         controller: _goalController,
//                         hintText: AppStrings.yourGoalHint,
//                         keyboardType: TextInputType.number,
//                         validator: (val) => controller.validateGoal(val!),
//                       ),
//                       Divider(),
//                       SizedBox(height: 8.h),
//                       Text(
//                         AppStrings.goalValidationMessage,
//                         style: TextStyleHelper.instance.body14Medium
//                             .copyWith(color: appTheme.color7C7C7C),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
//             child: Row(
//               children: [
//                 controller.isFromSettings.value
//                     ? SizedBox.shrink()
//                     : GestureDetector(
//                         onTap: () => Get.back(),
//                         child: CustomImageView(
//                           imagePath: ImageConstant.roundedBackArrow,
//                           height: 55.h,
//                           width: 53.w,
//                         ),
//                       ),
//                 controller.isFromSettings.value
//                     ? SizedBox.shrink()
//                     : SizedBox(
//                         width: 8.w,
//                       ),
//                 Expanded(
//                   child: CustomMainButton(
//                     text: controller.isFromSettings.value
//                         ? AppStrings.save
//                         : AppStrings.continueText,

//                     height: 55.h,
//                     showTrailingArrows:
//                         controller.isFromSettings.value ? false : true,
//                     // onTap: () {
//                     //   final input = _goalController.text.trim();
//                     //   final error = controller.validateGoal(input);
//                     //   if (error == null) {
//                     //     controller.goalPushup.value = input;
//                     //     Get.toNamed(Routes.complateSetup);
//                     //   }
//                     //  },
//                     // onTap: () async {
//                     //   final input = _goalController.text.trim();
//                     //   final error = controller.validateGoal(input);
//                     //   if (error == null) {
//                     //     await controller.saveGoalPushup(input);
//                     //     Get.toNamed(Routes.complateSetup);
//                     //   }
//                     // }
//                     // ..
//                     onTap: () async {
//                       final input = _goalController.text.trim();
//                       final error = controller.validateGoal(input);
//                       if (error == null) {
//                         await controller.saveGoalPushup(input);

//                         if (controller.isFromSettings.value) {
//                           Get.back(
//                               result: true); // Return to settings with success
//                         } else {
//                           Get.toNamed(Routes
//                               .complateSetup); // Continue to complete setup
//                         }
//                       }
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget progressBar(int step) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         circle(step == 1),
//         SizedBox(width: 10.h),
//         circle(step == 2),
//       ],
//     );
//   }

//   Widget circle(bool active) {
//     return Container(
//       height: 5.h,
//       width: 52.w,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(4.h),
//         color: active ? appTheme.color2D4DCC : appTheme.colorC4D3F0,
//       ),
//     );
//   }
// }
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/routes/pages.dart';
import 'package:parag_s_application/widgets/custom_image_view.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';
import 'package:parag_s_application/widgets/custom_text_field.dart';
import '../../core/app_export.dart';
import 'controller/landing_screen_controller.dart';

class GoalScreen extends StatefulWidget {
  @override
  State<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends State<GoalScreen> {
  final controller = Get.find<LandingScreenController>();

  late TextEditingController _goalController;

  @override
  void initState() {
    super.initState();
    final arguments = Get.arguments;
    _goalController = TextEditingController(
      text: arguments != null ? arguments['initialValue'] : '',
    );
  }

  @override
  void dispose() {
    _goalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: EdgeInsets.zero,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 24.h, vertical: 0.h),
                              child: Column(
                                children: [
                                  SizedBox(height: 30.h),
                                  progressBar(2),
                                  SizedBox(height: 40.h),
                                  Text(
                                    AppStrings.whatsYourGoal,
                                    style: TextStyleHelper
                                        .instance.headline24SemiBold
                                        .copyWith(
                                      fontWeight: FontWeight.w800,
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
                                        textColor: appTheme.color09092F
                                            .withOpacity(0.1),
                                        controller: _goalController,
                                        hintText: AppStrings.yourGoalHint,
                                        keyboardType: TextInputType.number,
                                        validator: (val) =>
                                            controller.validateGoal(val!),
                                        onChange: (value) {
                                          if (controller.isFromSettings.value) {
                                            controller.goalPushup.value = value;
                                          }
                                        },
                                      ),
                                      Divider(),
                                      SizedBox(height: 8.h),
                                      Text(
                                        AppStrings.goalValidationMessage,
                                        style: TextStyleHelper
                                            .instance.body14Medium
                                            .copyWith(
                                                color: appTheme.color7C7C7C),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16.h, vertical: 16.h),
                              child: Row(
                                children: [
                                  controller.isFromSettings.value
                                      ? SizedBox.shrink()
                                      : GestureDetector(
                                          onTap: () => Get.back(),
                                          child: CustomImageView(
                                            imagePath:
                                                ImageConstant.roundedBackArrow,
                                            height: 55.h,
                                            width: 53.w,
                                          ),
                                        ),
                                  controller.isFromSettings.value
                                      ? SizedBox.shrink()
                                      : SizedBox(
                                          width: 8.w,
                                        ),
                                  Expanded(
                                    child: CustomMainButton(
                                      text: controller.isFromSettings.value
                                          ? AppStrings.save
                                          : AppStrings.continueText,
                                      height: 55.h,
                                      showTrailingArrows:
                                          controller.isFromSettings.value
                                              ? false
                                              : true,
                                      onTap: () async {
                                        final input =
                                            _goalController.text.trim();
                                        final error =
                                            controller.validateGoal(input);
                                        if (error == null) {
                                          await controller
                                              .saveGoalPushup(input);

                                          if (controller.isFromSettings.value) {
                                            Get.back(
                                                result:
                                                    true); // Return to settings with success
                                          } else {
                                            Get.toNamed(Routes
                                                .complateSetup); // Continue to complete setup
                                          }
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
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
      height: 5.h,
      width: 52.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.h),
        color: active ? appTheme.color2D4DCC : appTheme.colorC4D3F0,
      ),
    );
  }
}
