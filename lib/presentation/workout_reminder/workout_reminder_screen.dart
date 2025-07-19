import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/presentation/notification/controller/notification_controller.dart';
import 'package:parag_s_application/presentation/setting/controller/setting_controller.dart';
import 'package:parag_s_application/service/notification_service.dart';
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
                      Obx(() => CupertinoSwitch(
                            value: notificationController.notificationEnabled,
                            activeTrackColor: appTheme.colorFF2563,
                            onChanged: (value) async {
                              if (value) {
                                // Request permissions if enabling
                                final result = await notificationController
                                    .notificationsPlugin
                                    .resolvePlatformSpecificImplementation<
                                        AndroidFlutterLocalNotificationsPlugin>()
                                    ?.requestNotificationsPermission();

                                if (result ?? false) {
                                  notificationController
                                      .toggleNotification(value);
                                } else {
                                  Get.snackbar(
                                    'Permission Required',
                                    'Please enable notifications in app settings',
                                    snackPosition: SnackPosition.BOTTOM,
                                  );
                                }
                              } else {
                                notificationController
                                    .toggleNotification(value);
                              }
                            },
                          )),
                      // Obx(() => CupertinoSwitch(
                      //       value: notificationController.notificationEnabled,
                      //       activeTrackColor: appTheme.colorFF2563,
                      //       onChanged: (value) {
                      //         notificationController.toggleNotification(value);
                      //       },
                      //     )),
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
              child:
                  // In your WorkoutReminderScreen build method, update the Obx section:
                  Obx(() {
                final selectedDays = settingsController.getFullDayNames();
                return Column(
                  children: [
                    for (final day in selectedDays) ...[
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: day == selectedDays.last ? 0 : 2.h,
                          left: 8.w,
                          right: 8.w,
                          top: day == selectedDays.first ? 0 : 3.h,
                        ),
                        child: _buildDayTimeCard(day),
                      ),
                      if (day != selectedDays.last)
                        Divider(
                          color: appTheme.gray200,
                          height: 1,
                        ),
                    ],
                  ],
                );
              }),
              //  Obx(() {
              //   final days = settingsController.getFullDayNames();
              //   return Column(
              //     children: [
              //       for (int i = 0; i < days.length; i++) ...[
              //         Padding(
              //           padding: EdgeInsets.only(
              //             bottom: i == days.length - 1 ? 0 : 2.h,
              //             left: 8.w,
              //             right: 8.w,
              //             top: i == 0 ? 0 : 3.h,
              //           ),
              //           child: _buildDayTimeCard(days[i]),
              //         ),
              //         if (i != days.length - 1)
              //           Divider(
              //             color: appTheme.gray200,
              //             height: 1,
              //           ),
              //       ],
              //     ],
              //   );
              // }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayTimeCard(String day) {
    return Obx(() {
      final time = notificationController.reminderTimes[day] ??
          TimeOfDay(hour: 8, minute: 0);
      String timeStr = _formatTimeOfDay(time);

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
      2022,
      1,
      1,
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
              borderRadius: BorderRadius.circular(12.sp)),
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
                      AppStrings.setTime,
                      style: TextStyle(
                          fontSize: 18.sp, fontWeight: FontWeight.w500),
                    ),
                  ),
                  Divider(
                    color: appTheme.gray200,
                  ),
                  SizedBox(
                    height: 8.h,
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
