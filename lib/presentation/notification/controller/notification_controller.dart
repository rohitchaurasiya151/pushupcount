import 'package:flutter/material.dart';
import 'package:parag_s_application/service/hive_service.dart';
import 'package:parag_s_application/service/notification_service.dart';
import '../../../core/app_export.dart';

class NotificationController extends GetxController {
  final HiveService _hiveService = HiveService.instance;
  final NotificationService _notificationService =
      Get.find<NotificationService>();

  final RxBool _notificationEnabled = false.obs;
  bool get notificationEnabled => _notificationEnabled.value;

  final RxMap<String, TimeOfDay> _reminderTimes = <String, TimeOfDay>{}.obs;
  Map<String, TimeOfDay> get reminderTimes => _reminderTimes;

  @override
  Future<void> onInit() async {
    super.onInit();
    _loadSettings();
    _setupNotificationListener();
  }

  void _loadSettings() {
    _notificationEnabled.value = _hiveService.isNotificationEnabled();
    final savedTimes = _hiveService.getReminderTimesForNotification();

    // Initialize with default times for all days if empty
    if (savedTimes.isEmpty) {
      _reminderTimes['Monday'] = const TimeOfDay(hour: 8, minute: 0);
      _reminderTimes['Tuesday'] = const TimeOfDay(hour: 8, minute: 0);
      _reminderTimes['Wednesday'] = const TimeOfDay(hour: 8, minute: 0);
      _reminderTimes['Thursday'] = const TimeOfDay(hour: 8, minute: 0);
      _reminderTimes['Friday'] = const TimeOfDay(hour: 8, minute: 0);
      _reminderTimes['Saturday'] = const TimeOfDay(hour: 8, minute: 0);
      _reminderTimes['Sunday'] = const TimeOfDay(hour: 8, minute: 0);
    } else {
      _reminderTimes.addAll(savedTimes);
    }
  }

  void _setupNotificationListener() {
    // Verify notification settings when app resumes
    WidgetsBinding.instance.addObserver(
      LifecycleEventHandler(
        resumeCallBack: () async {
          if (_notificationEnabled.value) {
            await _verifyScheduledNotifications();
          }
        },
      ),
    );
  }

  Future<void> _verifyScheduledNotifications() async {
    debugPrint("Verifying scheduled notifications...");
    await _scheduleAllReminders();
  }

  Future<void> toggleNotification(bool enabled) async {
    _notificationEnabled.value = enabled;
    await _hiveService.setNotificationEnabled(enabled);

    if (enabled) {
      // First verify notification permissions
      // final status = await _notificationService.checkPermissions();
      debugPrint("===> _scheduleAllReminders()");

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
    try {
      // Test notifications first
      // await _notificationService.testImmediateNotification();
      // await _notificationService.scheduleTestNotification();

      // Schedule all reminders with error handling
      for (final entry in _reminderTimes.entries) {
        try {
          await _notificationService.scheduleWorkoutReminder(
            dayName: entry.key,
            time: entry.value,
          );
          debugPrint(
              "✅ Scheduled ${entry.key} at ${entry.value.format(Get.context!)}");
        } catch (e) {
          debugPrint("❌ Failed to schedule ${entry.key}: $e");
        }
      }
      debugPrint("==============? Notification send ?================");
    } catch (e) {
      debugPrint("❌ Error in _scheduleAllReminders: $e");
      Get.snackbar(
        'Error',
        'Failed to schedule notifications',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> _rescheduleDayReminder(String day, TimeOfDay time) async {
    try {
      await _notificationService.cancelNotificationForDay(day);
      await _notificationService.scheduleWorkoutReminder(
        dayName: day,
        time: time,
      );
      debugPrint("♻️ Rescheduled $day at ${time.format(Get.context!)}");
    } catch (e) {
      debugPrint("❌ Error rescheduling $day: $e");
    }
  }
}

// Helper class for lifecycle events
class LifecycleEventHandler extends WidgetsBindingObserver {
  final Function resumeCallBack;

  LifecycleEventHandler({required this.resumeCallBack});

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      await resumeCallBack();
    }
  }
}
