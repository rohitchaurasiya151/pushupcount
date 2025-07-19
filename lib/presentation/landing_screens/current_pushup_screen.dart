// // ignore_for_file: deprecated_member_use

// import 'package:flutter/material.dart';
// import 'package:parag_s_application/core/utils/app_string.dart';
// import 'package:parag_s_application/widgets/custom_main_button.dart';
// import 'package:parag_s_application/widgets/custom_text_field.dart';
// import '../../core/app_export.dart';
// import 'controller/landing_screen_controller.dart';
// import 'goal_screen.dart';

// class CurrentPushupScreen extends StatelessWidget {
//   final controller = Get.find<LandingScreenController>();
//   final TextEditingController _pushupController = TextEditingController();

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
//                   progressBar(1),
//                   SizedBox(height: 37.h),
//                   Text(
//                     AppStrings.howManyPushups,
//                     style: TextStyleHelper.instance.headline24SemiBold.copyWith(
//                       fontWeight: FontWeight.w800,
//                       color: appTheme.color051859,
//                       fontSize: 28.sp,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   SizedBox(height: 190.h),
//                   CustomInputField(
//                     fontSize: 30.sp,
//                     textColor: appTheme.color09092F.withOpacity(0.1),
//                     controller: _pushupController,
//                     hintText: AppStrings.currentPushupHint,
//                     keyboardType: TextInputType.number,
//                   ),
//                   Divider(),
//                   SizedBox(height: 8.h),
//                   Text(
//                     AppStrings.pushupValidationMessage,
//                     style: TextStyleHelper.instance.body14Medium
//                         .copyWith(color: appTheme.color7C7C7C),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
//             child: CustomMainButton(
//               text: controller.isFromSettings.value
//                   ? AppStrings.save
//                   : AppStrings.next,
//               height: 55.h,
//               showTrailingArrows:
//                   controller.isFromSettings.value ? false : true,

//               onTap: () async {
//                 final input = _pushupController.text.trim();
//                 final error = controller.validateCurrentPushup(input);
//                 if (error == null) {
//                   await controller.saveCurrentPushup(input);

//                   if (controller.isFromSettings.value) {
//                     Get.back(result: true); // Return to settings with success
//                   } else {
//                     Get.to(() => GoalScreen()); // Continue to goal screen
//                   }
//                 }
//               },

//               // onTap: () async {
//               //   final input = _pushupController.text.trim();
//               //   final error = controller.validateCurrentPushup(input);
//               //   if (error == null) {
//               //     await controller.saveCurrentPushup(input);
//               //     Get.to(() => GoalScreen());
//               //   }
//               // }

//               // onTap: () {
//               //   final input = _pushupController.text.trim();
//               //   final error = controller.validateCurrentPushup(input);
//               //   if (error == null) {
//               //     controller.currentPushup.value = input;
//               //     Get.to(() => GoalScreen());
//               //   }
//               //  },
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
//         circle(true),
//         SizedBox(width: 10.h),
//         circle(false),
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
import 'package:parag_s_application/widgets/custom_main_button.dart';
import 'package:parag_s_application/widgets/custom_text_field.dart';
import '../../core/app_export.dart';
import 'controller/landing_screen_controller.dart';
import 'goal_screen.dart';

class CurrentPushupScreen extends StatefulWidget {
  @override
  State<CurrentPushupScreen> createState() => _CurrentPushupScreenState();
}

class _CurrentPushupScreenState extends State<CurrentPushupScreen> {
  final controller = Get.find<LandingScreenController>();

  late TextEditingController _pushupController;
  @override
  void initState() {
    super.initState();
    final arguments = Get.arguments;
    _pushupController = TextEditingController(
      text: arguments != null ? arguments['initialValue'] : '',
    );
  }

  @override
  void dispose() {
    _pushupController.dispose();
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
                                  progressBar(1),
                                  SizedBox(height: 37.h),
                                  Text(
                                    AppStrings.howManyPushups,
                                    style: TextStyleHelper
                                        .instance.headline24SemiBold
                                        .copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: appTheme.color051859,
                                      fontSize: 28.sp,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 190.h),
                                  CustomInputField(
                                    fontSize: 30.sp,
                                    textColor:
                                        appTheme.color09092F.withOpacity(0.1),
                                    controller: _pushupController,
                                    hintText: AppStrings.currentPushupHint,
                                    keyboardType: TextInputType.number,
                                    onChange: (value) {
                                      if (controller.isFromSettings.value) {
                                        controller.currentPushup.value = value;
                                      }
                                    },
                                  ),
                                  Divider(),
                                  SizedBox(height: 8.h),
                                  Text(
                                    AppStrings.pushupValidationMessage,
                                    style: TextStyleHelper.instance.body14Medium
                                        .copyWith(color: appTheme.color7C7C7C),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16.h, vertical: 16.h),
                              child: CustomMainButton(
                                text: controller.isFromSettings.value
                                    ? AppStrings.save
                                    : AppStrings.next,
                                height: 55.h,
                                showTrailingArrows:
                                    controller.isFromSettings.value
                                        ? false
                                        : true,
                                onTap: () async {
                                  final input = _pushupController.text.trim();
                                  final error =
                                      controller.validateCurrentPushup(input);
                                  if (error == null) {
                                    await controller.saveCurrentPushup(input);

                                    if (controller.isFromSettings.value) {
                                      Get.back(
                                          result:
                                              true); // Return to settings with success
                                    } else {
                                      Get.to(() =>
                                          GoalScreen()); // Continue to goal screen
                                    }
                                  }
                                },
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
        circle(true),
        SizedBox(width: 10.h),
        circle(false),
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
