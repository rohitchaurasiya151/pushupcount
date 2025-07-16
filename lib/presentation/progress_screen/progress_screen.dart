import 'package:flutter/material.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/widgets/custom_appBar.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:parag_s_application/core/app_export.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      appBar: CustomAppBar(
        title: AppStrings.yourProgress,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        child: Column(
          children: [
            CircularPercentIndicator(
              reverse: true,
              radius: 120.0.w,
              lineWidth: 25.0.w,
              percent: 0.6,
              center: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "60%",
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
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16.h,
                crossAxisSpacing: 16.w,
                childAspectRatio: 1.2,
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  statisticCard("12", AppStrings.startingMax, appTheme.black),
                  statisticCard("18", AppStrings.currentMax, appTheme.black),
                  statisticCard("30", AppStrings.GOAL, appTheme.blue600),
                  statisticCard("3", AppStrings.weeksDone, appTheme.black),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget statisticCard(String value, String label, Color textColor) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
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
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: appTheme.color7C7C7C,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
