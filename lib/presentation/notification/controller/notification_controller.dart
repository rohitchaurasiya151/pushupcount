import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:parag_s_application/presentation/setting/controller/setting_controller.dart';
import 'package:parag_s_application/service/hive_service.dart';
import 'package:parag_s_application/service/notification_service.dart';

import '../../../core/app_export.dart';

class NotificationController extends GetxController {
  final NotificationService _notificationService = NotificationService();
  final RxBool notificationsEnabled = false.obs;
  final RxMap<String, TimeOfDay> reminderTimes = <String, TimeOfDay>{}.obs;
  final HiveService _hiveService = HiveService.instance;

  @override
  void onInit() async {
    super.onInit();
    await _notificationService.init();
    await _loadNotificationSettings();

    if (notificationsEnabled.value) {
      await _scheduleSelectedDayNotifications();
    }
  }

  Future<void> _loadNotificationSettings() async {
    notificationsEnabled.value = _hiveService.isNotificationEnabled();

    final times = await _hiveService.getReminderTimesForNotification();
    if (times.isNotEmpty) {
      reminderTimes.addAll(times);
    } else {
      const defaultTime = TimeOfDay(hour: 8, minute: 0);
      for (final day in _allFullDayNames) {
        reminderTimes[day] = defaultTime;
      }
      await _saveReminderTimes();
    }
  }

  Future<void> _saveReminderTimes() async {
    await _hiveService.saveReminderTimesForNotification(reminderTimes);
  }

  Future<void> updateReminderTime(String day, TimeOfDay newTime) async {
    reminderTimes[day] = newTime;
    await _saveReminderTimes();

    if (notificationsEnabled.value) {
      await _scheduleDayNotification(day);
    }
  }

  Future<void> _scheduleDayNotification(String day) async {
    final time = reminderTimes[day] ?? const TimeOfDay(hour: 8, minute: 0);
    final dayOfWeek = _weekdayFromFullName(day);

    final nextInstance = _nextInstanceOfDayTime(dayOfWeek, time);

    await _notificationService.scheduleDailyNotification(
        nextInstance, dayOfWeek);
  }

  Future<void> _scheduleSelectedDayNotifications() async {
    await _notificationService.cancelAllNotifications();

    final settingsController = Get.find<SettingsController>();
    final selectedDays = settingsController.getFullDayNames();

    for (final day in selectedDays) {
      await _scheduleDayNotification(day);
    }
  }

  /// Turn notifications ON/OFF globally.
  Future<void> toggleNotifications(bool value) async {
    notificationsEnabled.value = value;
    await _hiveService.setNotificationEnabled(value);

    if (value) {
      await _scheduleSelectedDayNotifications();
    } else {
      await _notificationService.cancelAllNotifications();
    }
  }

  String formatTimeOfDay(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat.jm().format(dt);
  }

  static const List<String> _allFullDayNames = <String>[
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
  ];

  /// Map full name -> weekday int (Mon=1…Sun=7).
  int _weekdayFromFullName(String day) {
    switch (day) {
      case 'Monday':
        return DateTime.monday;
      case 'Tuesday':
        return DateTime.tuesday;
      case 'Wednesday':
        return DateTime.wednesday;
      case 'Thursday':
        return DateTime.thursday;
      case 'Friday':
        return DateTime.friday;
      case 'Saturday':
        return DateTime.saturday;
      case 'Sunday':
        return DateTime.sunday;
      default:
        return DateTime.monday;
    }
  }

  DateTime _nextInstanceOfDayTime(int weekday, TimeOfDay time) {
    final now = DateTime.now();
    DateTime scheduled = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    // Adjust to desired weekday.
    int daysToAdd = (weekday - now.weekday) % 7;
    scheduled = scheduled.add(Duration(days: daysToAdd));

    // If it's *today* but the target time already passed, push to next week.
    if (daysToAdd == 0 && scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 7));
    }

    return scheduled;
  }
}
