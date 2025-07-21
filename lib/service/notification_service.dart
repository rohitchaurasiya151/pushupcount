// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// import 'package:parag_s_application/presentation/setting/controller/setting_controller.dart';
// import 'package:timezone/data/latest.dart' as tz;
// import 'package:timezone/timezone.dart' as tz;

// import '../core/app_export.dart';

// class NotificationService {
//   static final NotificationService _instance = NotificationService._internal();

//   factory NotificationService() => _instance;

//   NotificationService._internal();

//   final FlutterLocalNotificationsPlugin _notificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   String _currentTimeZone = 'UTC';

//   final SettingsController _settingsController = Get.put(SettingsController());

//   bool _initialized = false;

//   Future<void> init() async {
//     if (_initialized) return;

//     tz.initializeTimeZones();
//     await _detectTimezone();

//     const AndroidInitializationSettings initializationSettingsAndroid =
//         AndroidInitializationSettings('@mipmap/ic_launcher');

//     final DarwinInitializationSettings initializationSettingsDarwin =
//         DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestBadgePermission: true,
//       requestSoundPermission: true,
//     );

//     final InitializationSettings initializationSettings =
//         InitializationSettings(
//       android: initializationSettingsAndroid,
//       iOS: initializationSettingsDarwin,
//     );

//     await _notificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (NotificationResponse response) {
//         _handleNotificationTap();
//       },
//     );

//     _initialized = true;
//   }

//   void _handleNotificationTap() {
//     final today = DateTime.now().weekday;
//     final selectedDays = _settingsController.selectedDays;

//     if (!_isTodaySelected(today, selectedDays)) {
//       Get.snackbar(
//         'Reminder',
//         "Today isn't your workout day",
//         snackPosition: SnackPosition.BOTTOM,
//       );
//     }
//   }

//   Future<void> _detectTimezone() async {
//     try {
//       final now = DateTime.now();
//       final offset = now.timeZoneOffset;
//       _currentTimeZone = _offsetToTimezone(offset);
//       tz.setLocalLocation(tz.getLocation(_currentTimeZone));
//     } catch (e) {
//       debugPrint('Error detecting timezone: $e');
//       _currentTimeZone = 'UTC';
//       tz.setLocalLocation(tz.getLocation('UTC'));
//     }
//   }

//   Future<void> scheduleDailyNotification(DateTime scheduledTime, int id) async {
//     try {
//       if (!_initialized) await init();

//       final location = tz.getLocation(_currentTimeZone);
//       final scheduled = tz.TZDateTime.from(
//         DateTime(
//           scheduledTime.year,
//           scheduledTime.month,
//           scheduledTime.day,
//           scheduledTime.hour,
//           scheduledTime.minute,
//           0,
//           0,
//           0,
//         ),
//         location,
//       );

//       await _notificationsPlugin.cancel(id);

//       await _notificationsPlugin.zonedSchedule(
//         id,
//         "Workout Reminder",
//         "Time for your training!",
//         scheduled,
//         _notificationDetails(),
//         androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//         matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
//       );

//       debugPrint(
//           '[NotificationServicesss] Scheduled (weekly) id=$id at $scheduled (local=$_currentTimeZone)');
//     } catch (e) {
//       debugPrint('Error scheduling notification: $e');
//     }
//   }

//   bool _isTodaySelected(int today, List<String> selectedDays) {
//     final dayAbbreviations = {
//       1: 'Mon',
//       2: 'Tue',
//       3: 'Wed',
//       4: 'Thu',
//       5: 'Fri',
//       6: 'Sat',
//       7: 'Sun',
//     };
//     return selectedDays.contains(dayAbbreviations[today]);
//   }

//   /// Very small offset->tz map. Extend if needed.
//   String _offsetToTimezone(Duration offset) {
//     final hours = offset.inHours;
//     final minutes = offset.inMinutes % 60;

//     if (hours == 5 && minutes == 30) return 'Asia/Kolkata';
//     if (hours == 0 && minutes == 0) return 'UTC';
//     if (hours == -5 && minutes == 0) return 'America/New_York';
//     if (hours == -8 && minutes == 0) return 'America/Los_Angeles';
//     if (hours == 1 && minutes == 0) return 'Europe/London';
//     if (hours == 9 && minutes == 0) return 'Asia/Tokyo';
//     if (hours == 8 && minutes == 0) return 'Asia/Shanghai';
//     if (hours == 10 && minutes == 0) return 'Australia/Sydney';
//     return 'UTC';
//   }

//   Future<void> cancelAllNotifications() async {
//     if (!_initialized) await init();
//     await _notificationsPlugin.cancelAll();
//   }

//   Future<void> cancelNotification(int id) async {
//     if (!_initialized) await init();
//     await _notificationsPlugin.cancel(id);
//   }

//   NotificationDetails _notificationDetails() {
//     return const NotificationDetails(
//       android: AndroidNotificationDetails(
//         'workout_reminder_channel_2',
//         'Workout Reminders',
//         channelDescription: 'Channel for workout reminder notifications',
//         importance: Importance.max,
//         priority: Priority.high,
//         showWhen: false,
//         enableVibration: true,
//         playSound: true,
//       ),
//       iOS: DarwinNotificationDetails(
//         sound: 'default',
//         presentAlert: true,
//         presentBadge: true,
//         presentSound: true,
//       ),
//     );
//   }
// }
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../../presentation/setting/controller/setting_controller.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() => _instance;

  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  final SettingsController _settingsController = Get.put(SettingsController());

  String _currentTimeZone = 'UTC';
  bool _initialized = false;

  /// Initialize the notification service
  Future<void> init() async {
    if (_initialized) return;

    // Initialize timezone data
    tz.initializeTimeZones();
    await _detectTimezone();

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iOSInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    final initSettings = InitializationSettings(
      android: androidInit,
      iOS: iOSInit,
    );

    await _notificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (response) {
        _handleNotificationTap();
      },
    );

    // await _requestPermissions();

    _initialized = true;
    debugPrint('[NotificationService] Initialized');
  }

  /// Show a test notification
  Future<void> showInstantNotification() async {
    if (!_initialized) await init();
    await _notificationsPlugin.show(
      999,
      "Test Notification",
      "This is a test notification",
      _notificationDetails(),
    );
  }

  /// Schedule a daily notification
  Future<void> scheduleDailyNotification(DateTime time, int id) async {
    if (!_initialized) await init();

    final scheduledTime = tz.TZDateTime.from(
      DateTime(time.year, time.month, time.day, time.hour, time.minute),
      tz.getLocation(_currentTimeZone),
    );

    await _notificationsPlugin.cancel(id);

    await _notificationsPlugin.zonedSchedule(
      id,
      "Workout Reminder",
      "Time for your training!",
      scheduledTime,
      _notificationDetails(),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );

    debugPrint('[NotificationService] Scheduled ID=$id at $scheduledTime');
  }

  /// Cancel a specific notification
  Future<void> cancelNotification(int id) async {
    if (!_initialized) await init();
    await _notificationsPlugin.cancel(id);
  }

  /// Cancel all notifications
  Future<void> cancelAllNotifications() async {
    if (!_initialized) await init();
    await _notificationsPlugin.cancelAll();
  }

  /// Handle notification tap
  void _handleNotificationTap() {
    final today = DateTime.now().weekday;
    final selectedDays = _settingsController.selectedDays;

    if (!_isTodaySelected(today, selectedDays)) {
      Get.snackbar(
        'Reminder',
        "Today isn't your workout day",
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      debugPrint('[NotificationService] Valid workout day');
    }
  }

  /// Get notification details
  NotificationDetails _notificationDetails() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        'workout_reminder_channel',
        'Workout Reminders',
        channelDescription: 'Channel for workout reminder notifications',
        importance: Importance.max,
        priority: Priority.high,
        showWhen: true,
        enableVibration: true,
        playSound: true,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        sound: 'default',
      ),
    );
  }

  /// Detect and set the correct timezone
  Future<void> _detectTimezone() async {
    try {
      final now = DateTime.now();
      final offset = now.timeZoneOffset;
      _currentTimeZone = _offsetToTimezone(offset);
      tz.setLocalLocation(tz.getLocation(_currentTimeZone));
      debugPrint('[NotificationService] Timezone set to $_currentTimeZone');
    } catch (e) {
      debugPrint('[NotificationService] Timezone error: $e');
      _currentTimeZone = 'UTC';
      tz.setLocalLocation(tz.getLocation('UTC'));
    }
  }

  /// Match offset to common timezone
  String _offsetToTimezone(Duration offset) {
    final hours = offset.inHours;
    final minutes = offset.inMinutes % 60;

    if (hours == 5 && minutes == 30) return 'Asia/Kolkata';
    if (hours == 0 && minutes == 0) return 'UTC';
    if (hours == -5 && minutes == 0) return 'America/New_York';
    if (hours == -8 && minutes == 0) return 'America/Los_Angeles';
    if (hours == 1 && minutes == 0) return 'Europe/London';
    if (hours == 9 && minutes == 0) return 'Asia/Tokyo';
    if (hours == 8 && minutes == 0) return 'Asia/Shanghai';
    if (hours == 10 && minutes == 0) return 'Australia/Sydney';

    return 'UTC'; // default fallback
  }

  /// Check if today is a selected workout day
  bool _isTodaySelected(int today, List<String> selectedDays) {
    const dayAbbreviations = {
      1: 'Mon',
      2: 'Tue',
      3: 'Wed',
      4: 'Thu',
      5: 'Fri',
      6: 'Sat',
      7: 'Sun',
    };
    return selectedDays.contains(dayAbbreviations[today]);
  }

  Future<bool> requestPermissions() async {
    if (Platform.isIOS) {
      final result = await _notificationsPlugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(alert: true, badge: true, sound: true);
      return result ?? false;
    } else {
      return true;
    }
  }

  /// Ask iOS for notification permission (and Android 13+ if needed)
  // Future<void> _requestPermissions() async {
  //   final status = await Permission.notification.status;
  //   if (!status.isGranted) {
  //     await Permission.notification.request();
  //   }
  // }
}
