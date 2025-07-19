import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:parag_s_application/service/hive_service.dart';
import 'package:parag_s_application/service/notification_service.dart';
import '../../../core/app_export.dart';

class NotificationController extends GetxController {
  final HiveService _hiveService = HiveService.instance;
  final NotificationService _notificationService =
      Get.find<NotificationService>();
  final FlutterLocalNotificationsPlugin notificationsPlugin =
      FlutterLocalNotificationsPlugin();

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
      await _notificationService.testImmediateNotification();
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

// import 'package:flutter/material.dart';
// import 'package:flutter/foundation.dart'; // for debugPrint
// import 'package:get/get.dart';
// import 'package:parag_s_application/service/hive_service.dart';
// import 'package:timezone/timezone.dart' as tz;
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class NotificationController extends GetxController {
//   final HiveService _hiveService = HiveService.instance;
//   final FlutterLocalNotificationsPlugin notificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   final RxBool notificationEnabled = false.obs;
//   final RxMap<String, TimeOfDay> reminderTimes = <String, TimeOfDay>{}.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     debugPrint(
//         '[NotificationController] onInit -> initializing notifications and loading settings...');
//     _initializeNotifications();
//     _loadSettings();
//   }

//   Future<void> _initializeNotifications() async {
//     debugPrint('[NotificationController] _initializeNotifications() called.');
//     const AndroidInitializationSettings initializationSettingsAndroid =
//         AndroidInitializationSettings('@mipmap/ic_launcher');

//     final InitializationSettings initializationSettings =
//         InitializationSettings(
//       android: initializationSettingsAndroid,
//     );

//     await notificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (NotificationResponse response) {
//         debugPrint(
//             '[NotificationController] Notification tapped. Payload: ${response.payload}');
//         // Handle notification tap if needed
//       },
//     );
//     debugPrint('[NotificationController] Notifications initialized.');
//   }

//   Future<void> _loadSettings() async {
//     debugPrint(
//         '[NotificationController] _loadSettings() -> fetching saved settings from Hive...');
//     notificationEnabled.value = _hiveService.isNotificationEnabled();
//     debugPrint(
//         '[NotificationController] Notification enabled from Hive: ${notificationEnabled.value}');

//     // Load saved times or set defaults
//     final savedTimes = _hiveService.getReminderTimesForNotification();
//     debugPrint(
//         '[NotificationController] Saved reminder times from Hive: $savedTimes');

//     final selectedDays = _hiveService.getSelectedDays().map((abbrev) {
//       switch (abbrev) {
//         case 'Mon':
//           return 'Monday';
//         case 'Tue':
//           return 'Tuesday';
//         case 'Wed':
//           return 'Wednesday';
//         case 'Thu':
//           return 'Thursday';
//         case 'Fri':
//           return 'Friday';
//         case 'Sat':
//           return 'Saturday';
//         case 'Sun':
//           return 'Sunday';
//         default:
//           return abbrev;
//       }
//     }).toList();
//     debugPrint(
//         '[NotificationController] Selected days (expanded): $selectedDays');

//     // Initialize with saved times or default (8:00 AM)
//     reminderTimes.value = {
//       for (var day in selectedDays)
//         day: savedTimes[day] ?? const TimeOfDay(hour: 8, minute: 0)
//     };
//     debugPrint(
//         '[NotificationController] Effective reminderTimes: $reminderTimes');

//     // If notifications are enabled, make sure they're scheduled.
//     if (notificationEnabled.value) {
//       debugPrint(
//           '[NotificationController] Notifications enabled -> scheduling all.');
//       await scheduleAllNotifications();
//     }
//   }

//   Future<void> toggleNotification(bool value) async {
//     debugPrint('[NotificationController] toggleNotification($value) called.');
//     notificationEnabled.value = value;
//     await _hiveService.setNotificationEnabled(value);
//     debugPrint(
//         '[NotificationController] Hive updated -> notificationEnabled=$value');

//     if (value) {
//       debugPrint(
//           '[NotificationController] Enabling notifications. Scheduling all...');
//       await scheduleAllNotifications();
//     } else {
//       debugPrint(
//           '[NotificationController] Disabling notifications. Cancelling all...');
//       await cancelAllNotifications();
//     }
//   }

//   Future<void> updateReminderTime(String day, TimeOfDay newTime) async {
//     debugPrint(
//         '[NotificationController] updateReminderTime(day=$day, time=$newTime) called.');
//     reminderTimes[day] = newTime;
//     debugPrint(
//         '[NotificationController] reminderTimes updated in memory: $reminderTimes');

//     await _hiveService.saveReminderTimesForNotification(reminderTimes);
//     debugPrint(
//         '[NotificationController] Reminder time saved to Hive for $day -> $newTime');

//     if (notificationEnabled.value) {
//       debugPrint(
//           '[NotificationController] Notifications enabled -> rescheduling $day.');
//       await _scheduleNotificationForDay(day);
//     }
//   }

//   Future<void> scheduleAllNotifications() async {
//     debugPrint(
//         '[NotificationController] scheduleAllNotifications() -> scheduling for days: ${reminderTimes.keys.toList()}');
//     for (final day in reminderTimes.keys) {
//       await _scheduleNotificationForDay(day);
//     }
//     debugPrint('[NotificationController] scheduleAllNotifications() complete.');
//   }

//   Future<void> _scheduleNotificationForDay(String day) async {
//     final time = reminderTimes[day]!;
//     final now = DateTime.now();
//     final scheduledDate = _nextInstanceOfDayTime(day, time);
//     debugPrint(
//         '[NotificationController] _scheduleNotificationForDay($day) -> now=$now, time=$time, next=$scheduledDate');

//     await notificationsPlugin.zonedSchedule(
//       day.hashCode,
//       'Workout Reminder',
//       'Time for your pushup training! Stay consistent!',
//       scheduledDate,
//       const NotificationDetails(
//         android: AndroidNotificationDetails(
//           'workout_reminder_channel',
//           'Workout Reminders',
//           channelDescription: 'Notifications for workout reminders',
//           importance: Importance.high,
//           priority: Priority.high,
//           playSound: true,
//         ),
//       ),
//       matchDateTimeComponents: _getDateTimeComponents(day),
//       androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
//     );
//     debugPrint(
//         '[NotificationController] Scheduled notification -> id=${day.hashCode}, day=$day, at=$scheduledDate (local tz).');
//   }

//   tz.TZDateTime _nextInstanceOfDayTime(String day, TimeOfDay time) {
//     final now = tz.TZDateTime.now(tz.local);
//     final scheduledDate = tz.TZDateTime(
//       tz.local,
//       now.year,
//       now.month,
//       now.day,
//       time.hour,
//       time.minute,
//     );

//     // Find the next occurrence of this day
//     int daysToAdd = _daysUntilNext(day, now.weekday);
//     tz.TZDateTime result;
//     if (daysToAdd > 0 || (daysToAdd == 0 && scheduledDate.isBefore(now))) {
//       result = scheduledDate.add(Duration(days: daysToAdd));
//     } else {
//       result = scheduledDate;
//     }

//     debugPrint(
//         '[NotificationController] _nextInstanceOfDayTime(day=$day, time=$time) -> now=$now, scheduledDate=$scheduledDate, daysToAdd=$daysToAdd, result=$result');
//     return result;
//   }

//   int _daysUntilNext(String day, int currentWeekday) {
//     final dayIndex = _dayToIndex(day);
//     int diff;
//     if (dayIndex > currentWeekday) {
//       diff = dayIndex - currentWeekday;
//     } else {
//       diff = 7 - (currentWeekday - dayIndex);
//     }
//     debugPrint(
//         '[NotificationController] _daysUntilNext(day=$day -> $dayIndex, currentWeekday=$currentWeekday) = $diff');
//     return diff;
//   }

//   int _dayToIndex(String day) {
//     switch (day.toLowerCase()) {
//       case 'monday':
//         return 1;
//       case 'tuesday':
//         return 2;
//       case 'wednesday':
//         return 3;
//       case 'thursday':
//         return 4;
//       case 'friday':
//         return 5;
//       case 'saturday':
//         return 6;
//       case 'sunday':
//         return 7;
//       default:
//         debugPrint(
//             '[NotificationController] _dayToIndex() unknown day="$day" -> defaulting to Monday(1).');
//         return 1;
//     }
//   }

//   DateTimeComponents _getDateTimeComponents(String day) {
//     // Always schedule weekly at specified time.
//     debugPrint(
//         '[NotificationController] _getDateTimeComponents($day) -> DateTimeComponents.dayOfWeekAndTime');
//     return DateTimeComponents.dayOfWeekAndTime;
//   }

//   Future<void> cancelAllNotifications() async {
//     debugPrint('[NotificationController] cancelAllNotifications() called.');
//     await notificationsPlugin.cancelAll();
//     debugPrint('[NotificationController] All notifications cancelled.');
//   }
// }
