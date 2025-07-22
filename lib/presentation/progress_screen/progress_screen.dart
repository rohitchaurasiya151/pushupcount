import 'package:flutter/material.dart';
import 'package:parag_s_application/presentation/landing_screens/controller/landing_screen_controller.dart';
import 'package:parag_s_application/presentation/workout_screen/controller/workout_controller.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/widgets/custom_appBar.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'controller/progress_controller.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProgressController());
    final landingScreenController = Get.put(LandingScreenController());
    final WorkoutController workoutController = Get.put(WorkoutController());

    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      appBar: CustomAppBar(title: AppStrings.yourProgress),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Obx(() {
                final percent = controller.progressPercent;
                final percentLabel = controller.progressLabel;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CircularPercentIndicator(
                      radius: 120.0.w,
                      lineWidth: 25.0.w,
                      percent: percent,
                      center: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            percentLabel,
                            style: TextStyle(
                              fontSize: 46,
                              fontWeight: FontWeight.w500,
                              color: appTheme.color2D4DCC,
                            ),
                          ),
                          Text(
                            AppStrings.toGoal,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: appTheme.color7C7C7C,
                            ),
                          ),
                        ],
                      ),
                      circularStrokeCap: CircularStrokeCap.round,
                      progressColor: appTheme.blue600,
                      backgroundColor: appTheme.colorFFE5E7,
                    ),
                    SizedBox(height: 32.h),
                    GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16.h,
                      crossAxisSpacing: 16.w,
                      childAspectRatio: 1.45,
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        statisticCard(
                          int.parse(landingScreenController.currentPushup.value
                                  .toString())
                              .toString(),
                          AppStrings.startingMax,
                          appTheme.black,
                        ),
                        statisticCard(
                          int.parse(
                            landingScreenController.currentPushup.value
                                .toString(),
                          ).toString(),
                          AppStrings.currentMax,
                          appTheme.black,
                        ),
                        statisticCard(
                          int.parse(
                            controller.goalMax.value.toString(),
                          ).toString(),
                          AppStrings.GOAL,
                          appTheme.blue600,
                        ),
                        Obx(() => statisticCard(
                              "${workoutController.currentWeek.value - 1}",
                              AppStrings.weeksDone,
                              appTheme.black,
                            )),
                      ],
                    ),
                  ],
                );
              }),
            ),
          );
        },
      ),
    );
  }

  Widget statisticCard(String value, String label, Color textColor) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(20.w),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
              color: appTheme.color7C7C7C,
            ),
          ),
          SizedBox(height: 3.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 36.sp,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
