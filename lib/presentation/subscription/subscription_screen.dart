import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:parag_s_application/core/app_export.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Padding(
          padding:   EdgeInsets.all(16.sp),
          child: Column(crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: 32.w,
                  height: 32.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.h),
                    color: const Color(0xFFF2F4F7),
                    shape: BoxShape.rectangle,
                  ),
                  child: const Icon(
                    Icons.close,
                    size: 18,
                    color: Color(0xFF667085),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 32.h),
                    Text(
                      "Go Pro To Keep\nProgressing!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF1F2F67),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "Unlock premium workouts, challenges,\nand progress insights.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xFF667085),
                      ),
                    ),
                    SizedBox(height: 32.h),
                    _buildFeatureList(),
                    _buildSubscribeButton(),
                    SizedBox(height: 12.h),
                    Text(
                      "7-day free trial starts automatically.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xFF667085),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    GestureDetector(
                      onTap: () {
                        // Restore Purchase logic
                      },
                      child: Text(
                        "Restore Purchase",
                        style: TextStyle(
                          fontSize: 14.sp,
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
    );
  }

  Widget _buildFeatureList() {
    final features = [
      {
        "icon": Icons.check_circle,
        "title": "Personalized Plans",
        "desc": "Stay on track with custom routines\nbuilt just for you.",
        "active": true,
      },
      {
        "icon": Icons.notifications_active_rounded,
        "title": "Workout Reminders",
        "desc": "Never miss a session get gentle\nnudges to move.",
        "active": false,
      },
      {
        "icon": Icons.star_border,
        "title": "Progress Tracking",
        "desc": "See how far you've come and where\nyou're headed next.",
        "active": false,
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
                left: 15.w,
                child: Container(
                  width: 2.w,
                  color: const Color(0xFFDFE4EA),
                ),
              ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 30.w,
                  height: 30.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF2563EB),
                  ),
                  child: Icon(
                    item['icon'] as IconData,
                    size: 18.sp,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 24.h),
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

  Widget _buildSubscribeButton() {
    return GestureDetector(
      onTap: () {
        // Subscription logic here
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: const Color(0xFF2563EB),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Center(
          child: Text(
            "\$4.00/month\nStart Subscription",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.white,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
        ),
      ),
    );
  }
}
