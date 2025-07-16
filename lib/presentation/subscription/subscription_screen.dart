import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/core/utils/app_string.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16.sp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: SvgPicture.asset(ImageConstant.closeIcon)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 32.h),
                      Text(
                        AppStrings.subscriptionTitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 34.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xff1F2F67),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        AppStrings.subscriptionSubtitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFF667085),
                        ),
                      ),
                      SizedBox(height: 32.h),
                      Align(alignment: Alignment.center, child: featureList()),
                      SizedBox(height: 32.h),
                      subscribeButton(),
                      SizedBox(height: 12.h),
                      Text(
                        AppStrings.freeTrialNote,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFF667085),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      GestureDetector(
                        onTap: () {},
                        child: Text(
                          AppStrings.restorePurchase,
                          style: TextStyle(
                            fontSize: 18.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget featureList() {
    final features = [
      {
        "icon": ImageConstant.doneSvg,
        "title": AppStrings.personalizedPlans,
        "desc": AppStrings.personalizedPlansDesc,
        "active": true,
      },
      {
        "icon": ImageConstant.notificationSvg,
        "title": AppStrings.workoutReminders,
        "desc": AppStrings.workoutRemindersDesc,
        "active": false,
      },
      {
        "icon": ImageConstant.starSvg,
        "title": AppStrings.progressTracking,
        "desc": AppStrings.progressTrackingDesc,
        "active": true,
      },
    ];

    return Column(
      children: List.generate(features.length, (index) {
        final item = features[index];
        final isLast = index == features.length - 1;

        return Stack(
          children: [
            if (!isLast)
              Positioned(
                top: 0,
                bottom: -12.h,
                left: 20.w,
                child: Container(
                  width: 3.w,
                  color: const Color(0xffC5DDFF),
                ),
              ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset("${item['icon']}"),
                SizedBox(width: 12.w),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 24.h, top: 8.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${item['title']!}",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF1F2F67),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          "${item['desc']!}",
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: const Color(0xFF667085),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }

  Widget subscribeButton() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: const Color(0xFF2563EB),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Center(
          child: Text(
            AppStrings.startSubscriptionButton,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20.sp,
              color: Color(0xFFFFFFFF),
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
        ),
      ),
    );
  }
}
