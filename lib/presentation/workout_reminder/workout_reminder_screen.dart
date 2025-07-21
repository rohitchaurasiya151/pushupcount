import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:parag_s_application/core/utils/app_snackbar.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/presentation/notification/controller/notification_controller.dart';
import 'package:parag_s_application/presentation/setting/controller/setting_controller.dart';
import 'package:parag_s_application/widgets/custom_appBar.dart';
import 'package:parag_s_application/widgets/custom_image_view.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';

class WorkoutReminderScreen extends StatelessWidget {
  WorkoutReminderScreen({super.key});

  final NotificationController notificationController =
      Get.put(NotificationController());
  final SettingsController settingsController = Get.find<SettingsController>();

  String _formatTimeOfDay(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return TimeOfDay.fromDateTime(dt).format(Get.context!);
  }

  Future<bool> _checkAndRequestNotificationPermission() async {
    try {
      if (GetPlatform.isIOS) {
        final status = await Permission.notification.request();
        if (status.isGranted) {
          return true;
        } else if (status.isPermanentlyDenied) {
          await openAppSettings();
        }
        return false;
      } else if (GetPlatform.isAndroid) {
        final status = await Permission.notification.status;
        if (status.isGranted) {
          return true;
        } else if (status.isDenied) {
          final requestStatus = await Permission.notification.request();
          return requestStatus.isGranted;
        } else if (status.isPermanentlyDenied) {
          await openAppSettings();
          return false;
        }
      }
      return true;
    } catch (e) {
      debugPrint('Permission error: $e');
      return false;
    }
  }

  Future<void> _handleToggleChange(bool value) async {
    if (value) {
      if (Platform.isAndroid) {
        final hasPermission = await _checkAndRequestNotificationPermission();
        if (!hasPermission) {
          AppSnackbar()
              .showError("Please enable notification permissions in settings");

          return;
        }
      }
    }
    await notificationController.toggleNotifications(value);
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
                borderRadius: BorderRadius.circular(10.r),
              ),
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
                          color: appTheme.color3B414D,
                        ),
                      ),
                      Obx(() => CupertinoSwitch(
                            value: notificationController
                                .notificationsEnabled.value,
                            activeTrackColor: appTheme.colorFF2563,
                            onChanged: _handleToggleChange,
                          )),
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
            Obx(() {
              final selectedDays = settingsController.getFullDayNames();
              return Container(
                padding: EdgeInsets.symmetric(vertical: 4.h),
                decoration: BoxDecoration(
                  color: appTheme.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    for (int i = 0; i < selectedDays.length; i++) ...[
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: i == selectedDays.length - 1 ? 0 : 2.h,
                          left: 8.w,
                          right: 8.w,
                          top: i == 0 ? 0 : 3.h,
                        ),
                        child: _buildDayTimeCard(selectedDays[i]),
                      ),
                      if (i != selectedDays.length - 1)
                        Divider(color: appTheme.gray200, height: 1),
                    ],
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildDayTimeCard(String day) {
    return Obx(() {
      final time = notificationController.reminderTimes[day] ??
          const TimeOfDay(hour: 8, minute: 0);
      final timeStr = _formatTimeOfDay(time);

      return GestureDetector(
        onTap: () => _showTimePickerDialog(day, time),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
          title: Text(
            "$day, $timeStr",
            style: TextStyle(
              fontSize: 17.sp,
              color: appTheme.colorFF6670,
            ),
          ),
          trailing: CustomImageView(imagePath: ImageConstant.rightArrow),
        ),
      );
    });
  }

  void _showTimePickerDialog(String day, TimeOfDay initialTime) {
    DateTime selectedDateTime = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
      initialTime.hour,
      initialTime.minute,
    );
    DateTime tempPickedDateTime = selectedDateTime;

    showDialog(
      context: Get.context!,
      builder: (_) {
        return AlertDialog(
          backgroundColor: appTheme.gray50,
          contentPadding: EdgeInsets.only(top: 0.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.sp),
          ),
          content: SizedBox(
            height: MediaQuery.of(Get.context!).size.height / 2,
            width: MediaQuery.of(Get.context!).size.height / 2.6,
            child: Padding(
              padding: EdgeInsets.all(16.sp),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: 0.h),
                    child: Text(
                      "Set Reminder Time for $day",
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Divider(color: appTheme.gray200),
                  SizedBox(height: 8.h),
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
                  SizedBox(height: 24.h),
                  CustomMainButton(
                    borderRadies: 12.r,
                    buttonColor: appTheme.blue600,
                    textColor: appTheme.white,
                    textSize: 16.sp,
                    onTap: () {
                      final newTime =
                          TimeOfDay.fromDateTime(tempPickedDateTime);
                      notificationController.updateReminderTime(day, newTime);
                      Get.back();
                    },
                    text: AppStrings.apply,
                    height: 50.h,
                  ),
                  SizedBox(height: 10.h),
                  CustomMainButton(
                    borderRadies: 12.r,
                    onTap: () => Get.back(),
                    text: AppStrings.cancel,
                    textColor: appTheme.colorFF6670,
                    isEnabled: false,
                    forceTap: true,
                    textSize: 16.sp,
                    height: 50.h,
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
