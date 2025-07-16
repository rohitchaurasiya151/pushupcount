import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/widgets/custom_appBar.dart';
import 'package:parag_s_application/widgets/custom_image_view.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';

class WorkoutReminderScreen extends StatefulWidget {
  const WorkoutReminderScreen({super.key});

  @override
  State<WorkoutReminderScreen> createState() => _WorkoutReminderScreenState();
}

class _WorkoutReminderScreenState extends State<WorkoutReminderScreen> {
  bool isSwitched = false;

  final Map<String, TimeOfDay> selectedTimes = {
    'Monday': TimeOfDay(hour: 8, minute: 0),
    'Wednesday': TimeOfDay(hour: 8, minute: 0),
    'Friday': TimeOfDay(hour: 8, minute: 0),
  };

  String _formatTimeOfDay(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return TimeOfDay.fromDateTime(dt).format(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      appBar: CustomAppBar(
        isBackArrow: true,
        title: AppStrings.workoutReminders,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 17.h, horizontal: 18.w),
              decoration: BoxDecoration(
                  color: appTheme.white,
                  borderRadius: BorderRadius.circular(10.r)),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.enableNotification,
                        style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            color: appTheme.color3B414D),
                      ),
                      CupertinoSwitch(
                        value: isSwitched,
                        activeTrackColor: appTheme.colorFF2563,
                        onChanged: (value) {
                          setState(() {
                            isSwitched = value;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    AppStrings.reminderSubText,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: appTheme.color9398A3,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            Container(
  padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 4.h),
  decoration: BoxDecoration(
    color: appTheme.white,
    borderRadius: BorderRadius.circular(10.r),
  ),
  clipBehavior: Clip.antiAlias,  
  child: Column(
    children: [
      Padding(
        padding: EdgeInsets.only(bottom: 2.h,left: 8.w,right: 8.w),
        child: _buildDayTimeCard(AppStrings.monday),
      ),
      Divider(
        color: appTheme.gray200,
        height: 1,  
       ),
      Padding(
        padding: EdgeInsets.symmetric(vertical: 3.h,horizontal: 8.w),
        child: _buildDayTimeCard(AppStrings.wednesday),
      ),
      Divider(
        color: appTheme.gray200,
        height: 1,
       ),
      Padding(
        padding: EdgeInsets.only(top: 2.h,left: 8.w,right: 8.w),
        child: _buildDayTimeCard(AppStrings.friday),
      ),
    ],
  ),
)
          ],
        ),
      ),
    );
  }

  Widget _buildDayTimeCard(String day) {
    String time = _formatTimeOfDay(selectedTimes[day]!);

    return GestureDetector(
      onTap: () {
        showTimePickerDialog(context, day);
      },
      child: ListTile(
          contentPadding:  EdgeInsets.symmetric(
            horizontal: 16.w,
          ),
          title: Text(
            "$day, $time",
            style: TextStyle(
              fontSize: 17.sp,
              color: appTheme.colorFF6670,
            ),
          ),
          trailing:
          CustomImageView(imagePath: ImageConstant.rightArrow,),
           ),
    );
  }

  void showTimePickerDialog(BuildContext context, String day) {
    TimeOfDay initialTime = selectedTimes[day]!;
    DateTime selectedDateTime = DateTime(
      2022,
      1,
      1,
      initialTime.hour,
      initialTime.minute,
    );
    DateTime tempPickedDateTime = selectedDateTime;

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: appTheme.gray50,
          contentPadding:  EdgeInsets.only(top: 0.h),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.sp)),
          content: SizedBox(
            height: MediaQuery.of(context).size.height / 2,
            width: MediaQuery.of(context).size.height / 2.6,
            child: Padding(
              padding: EdgeInsets.all(16.sp),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:   EdgeInsets.only(bottom:0.h),
                    child:   Text(
                      AppStrings.setTime,
                      style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500),
                    ),
                  ),
                  Divider(
                    color: appTheme.gray200,
                  ),
                  SizedBox(height: 8.h,),
                  Expanded(
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode.time,
                      initialDateTime: selectedDateTime,
                      use24hFormat: false,
                      onDateTimeChanged: (DateTime newDateTime) {
                        tempPickedDateTime = newDateTime;
                      },
                    ),
                  ),
                  SizedBox(
                    height: 24.h,
                  ),
                  CustomMainButton(
                    borderRadies: 12.r,
                    buttonColor: appTheme.blue600,
                    textColor: appTheme.white,
                    textSize: 16.sp,
                    onTap: () {
                      setState(() {
                        selectedTimes[day] =
                            TimeOfDay.fromDateTime(tempPickedDateTime);
                      });
                      Get.back();
                    },
                    text: AppStrings.apply,
                    height: 50.h,
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  CustomMainButton(
                    borderRadies: 12.r,
                    onTap: () {
                      Get.back();
                    },
                    text: AppStrings.cancel,
                    textColor: appTheme.colorFF6670,
                    isEnabled: false,
                    forceTap: true,
                    textSize: 16.sp,height: 50.h,
                  ),
                 ],
              ),
            ),
          ),
        );
      },
    );
  }
}
