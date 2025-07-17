import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parag_s_application/service/hive_service.dart';
import 'package:parag_s_application/service/notification_service.dart';

class NotificationController extends GetxController {
  final HiveService _hiveService = Get.find<HiveService>();
  final NotificationService _notificationService =
      Get.find<NotificationService>();

  final RxBool _notificationEnabled = false.obs;
  bool get notificationEnabled => _notificationEnabled.value;

  final RxMap<String, TimeOfDay> _reminderTimes = <String, TimeOfDay>{}.obs;
  Map<String, TimeOfDay> get reminderTimes => _reminderTimes;

  @override
  void onInit() {
    super.onInit();
    _loadSettings();
  }

  void _loadSettings() {
    _notificationEnabled.value = _hiveService.isNotificationEnabled();
    _reminderTimes.addAll(_hiveService.getReminderTimesForNotification());
  }

  Future<void> toggleNotification(bool enabled) async {
    _notificationEnabled.value = enabled;
    await _hiveService.setNotificationEnabled(enabled);

    if (enabled) {
      await _scheduleAllReminders();
    } else {
      await _notificationService.cancelAllNotifications();
    }
  }

  Future<void> updateReminderTime(String day, TimeOfDay time) async {
    _reminderTimes[day] = time;
    await _hiveService.saveReminderTimesForNotification(_reminderTimes);

    if (_notificationEnabled.value) {
      await _rescheduleDayReminder(day, time);
    }
  }

  Future<void> _scheduleAllReminders() async {
    final daysMap = {
      'Monday': 1,
      'Tuesday': 2,
      'Wednesday': 3,
      'Thursday': 4,
      'Friday': 5,
      'Saturday': 6,
      'Sunday': 7,
    };

    for (final entry in _reminderTimes.entries) {
      final dayNumber = daysMap[entry.key];
      if (dayNumber != null) {
        await _notificationService.scheduleWorkoutReminder(
          id: dayNumber, // Using day number as base ID
          title: 'Workout Reminder',
          body: 'Time for your workout!',
          time: entry.value,
          days: [dayNumber],
        );
      }
    }
  }

  Future<void> _rescheduleDayReminder(String day, TimeOfDay time) async {
    final daysMap = {
      'Monday': 1,
      'Tuesday': 2,
      'Wednesday': 3,
      'Thursday': 4,
      'Friday': 5,
      'Saturday': 6,
      'Sunday': 7,
    };

    final dayNumber = daysMap[day];
    if (dayNumber != null) {
      // First cancel existing notification for this day
      await _notificationService.cancelNotificationsForDay(dayNumber);

      // Schedule new one
      await _notificationService.scheduleWorkoutReminder(
        id: dayNumber,
        title: 'Workout Reminder',
        body: 'Time for your workout!',
        time: time,
        days: [dayNumber],
      );
    }
  }
}
