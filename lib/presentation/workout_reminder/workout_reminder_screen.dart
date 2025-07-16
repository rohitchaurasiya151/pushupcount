import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/widgets/custom_appBar.dart';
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
                  color: Color(0xFFFFFFFF),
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
                            color: Color(0xFF3B414D)),
                      ),
                      CupertinoSwitch(
                        value: isSwitched,
                        activeTrackColor: const Color(0xFF2563EB),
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
                      color: Color(0xFF9398A3),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Column(
                children: [
                  _buildDayTimeCard(AppStrings.monday),
                  Divider(
                    color: Color(0xffE5E7EB),
                  ),
                  _buildDayTimeCard(AppStrings.wednesday),
                  Divider(
                    color: Color(0xffE5E7EB),
                  ),
                  _buildDayTimeCard(AppStrings.friday),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayTimeCard(String day) {
    String time = _formatTimeOfDay(selectedTimes[day]!);

    return GestureDetector(
      onTap: () {
        _showTimePickerDialog(context, day);
      },
      child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          title: Text(
            "$day, $time",
            style: TextStyle(
              fontSize: 18.sp,
              color: Color(0xFF667085),
            ),
          ),
          trailing: SvgPicture.asset(ImageConstant.rightArrow)),
    );
  }

  void _showTimePickerDialog(BuildContext context, String day) {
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
          backgroundColor: Color(0xFFF9FAFB),
          contentPadding: const EdgeInsets.only(top: 16),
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
                  const Text(
                    AppStrings.setTime,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Divider(
                    color: Color(0xFFE5E7EB),
                  ),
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
                    buttonColor: Color(0xFF2563EB),
                    textColor: Color(0xFFFFFFFF),
                    textSize: 16.sp,
                    onTap: () {
                      setState(() {
                        selectedTimes[day] =
                            TimeOfDay.fromDateTime(tempPickedDateTime);
                      });
                      Get.back();
                    },
                    text: AppStrings.apply,
                    height: 57.h,
                  ),
                  SizedBox(
                    height: 11.h,
                  ),
                  CustomMainButton(
                    borderRadies: 12.r,
                    onTap: () {
                      Get.back();
                    },
                    text: AppStrings.cancel,
                    textColor: Color(0xFF667085),
                    isEnabled: false,
                    forceTap: true,
                    textSize: 16.sp,
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
