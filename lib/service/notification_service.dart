import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tzData;
import 'package:flutter/material.dart';
import '../core/app_export.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  late FlutterLocalNotificationsPlugin _notificationsPlugin;
  bool _isInitialized = false;

  // Mapping of day names to weekday numbers (Monday=1, Sunday=7)
  static const Map<String, int> _dayToWeekday = {
    'Monday': 1,
    'Tuesday': 2,
    'Wednesday': 3,
    'Thursday': 4,
    'Friday': 5,
    'Saturday': 6,
    'Sunday': 7,
  };

  Future<void> initialize() async {
    if (_isInitialized) return;

    debugPrint("🔔 Initializing NotificationService...");
    _notificationsPlugin = FlutterLocalNotificationsPlugin();

    // Initialize timezones
    tzData.initializeTimeZones();
    debugPrint("-- -- -- -- --> Current timezone: ${tz.local.name}");

    try {
      tz.setLocalLocation(
          tz.getLocation('Asia/Kolkata')); // Force IST for testing
    } catch (e) {
      tz.setLocalLocation(tz.getLocation('UTC'));
    }
    await _setLocalLocation();

    // Create high priority notification channel
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'workout_reminder_channel',
      'Workout Reminders',
      description: 'Notifications for workout reminders',
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
      ledColor: Colors.red,
      showBadge: true,
    );

    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    // Initialize plugin
    const AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: androidInitializationSettings,
    );

    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        debugPrint("📩 Notification tapped: ${response.payload}");
      },
    );

    // Request permissions (Android 13+)
    final androidPlugin =
        _notificationsPlugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      await androidPlugin.requestNotificationsPermission();
    }

    _isInitialized = true;
    debugPrint("✅ NotificationService initialized.");
  }

  Future<void> _setLocalLocation() async {
    try {
      final timezoneName = await _getLocalTimeZone();
      final location = tz.getLocation(timezoneName);
      tz.setLocalLocation(location);
      debugPrint("🌍 Local timezone set to: $timezoneName");
    } catch (e) {
      debugPrint("⚠️ Error setting timezone: $e");
      tz.setLocalLocation(tz.getLocation('UTC'));
    }
  }

  Future<String> _getLocalTimeZone() async {
    const platform = MethodChannel('samples.flutter.dev/timezone');
    try {
      return await platform.invokeMethod('getTimeZoneName');
    } on PlatformException catch (e) {
      debugPrint("Failed to get timezone: '${e.message}'.");
      return 'UTC';
    }
  }

  Future<void> scheduleWorkoutReminder({
    required String dayName,
    required TimeOfDay time,
    String title = 'Workout Reminder',
    String body = 'Time for your workout!',
  }) async {
    if (!_isInitialized) await initialize();

    final weekday = _dayToWeekday[dayName];
    if (weekday == null) {
      debugPrint("❌ Invalid day name: $dayName");
      return;
    }

    final scheduledDate = _nextInstanceOfDayAndTime(weekday, time);

    if (scheduledDate.isBefore(tz.TZDateTime.now(tz.local))) {
      debugPrint("⚠️ Attempted to schedule notification in the past");
      return;
    }

    debugPrint(
        "⏰ Scheduling notification for $dayName at ${Get.context != null ? time.format(Get.context!) : '${time.hour}:${time.minute}'}");
    debugPrint("📅 Scheduled date: ${scheduledDate.toLocal()}");

    // High priority notification details
    final androidDetails = AndroidNotificationDetails(
      'workout_reminder_channel',
      'Workout Reminders',
      channelDescription: 'Notifications for workout reminders',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      visibility: NotificationVisibility.public,
      timeoutAfter: 0,
      autoCancel: false,
      enableLights: true,
      ledColor: const Color.fromARGB(255, 255, 0, 0),
      ledOnMs: 1000,
      ledOffMs: 500,
      fullScreenIntent: true,
    );

    try {
      await _notificationsPlugin.zonedSchedule(
        _generateNotificationId(dayName),
        title,
        body,
        scheduledDate,
        NotificationDetails(android: androidDetails),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        payload: 'workout|$dayName',
      );
      debugPrint(
          "✅ Scheduled notification for $dayName at ${scheduledDate.toLocal()}");
    } catch (e) {
      debugPrint("⚠️ Error scheduling notification: $e");
      // Fallback to simpler notification if the first attempt fails
      await _notificationsPlugin.zonedSchedule(
        _generateNotificationId(dayName),
        title,
        body,
        scheduledDate,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'workout_reminder_channel',
            'Workout Reminders',
            importance: Importance.max,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );
    }
    debugPrint("""
📅 Scheduling Details:
  Current Time: ${tz.TZDateTime.now(tz.local)}
  Target Time: ${scheduledDate.toLocal()}
  Is After Now? ${scheduledDate.isAfter(tz.TZDateTime.now(tz.local))}
""");
    if (scheduledDate.isBefore(tz.TZDateTime.now(tz.local))) {
      debugPrint("❌ ERROR: Trying to schedule in the past!");
      return;
    }
  }

  int _generateNotificationId(String dayName) {
    return dayName.hashCode.abs();
  }

  tz.TZDateTime _nextInstanceOfDayAndTime(int weekday, TimeOfDay time) {
    final now = tz.TZDateTime.now(tz.local);
    debugPrint("\n" + "═" * 50);
    debugPrint("⌚ Current Time: ${now.toLocal()} (Weekday ${now.weekday})");
    debugPrint(
        "🎯 Target Time: ${Get.context != null ? time.format(Get.context!) : '${time.hour}:${time.minute}'} on ${_getDayName(weekday)}");

    // Create base scheduled date with target time TODAY
    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    // Calculate days needed to reach target weekday
    int daysToAdd = (weekday - now.weekday) % 7;
    daysToAdd = daysToAdd <= 0 ? daysToAdd + 7 : daysToAdd;

    // Apply the day adjustment
    scheduledDate = scheduledDate.add(Duration(days: daysToAdd));

    // Debug before special cases
    debugPrint("\n📊 Before Special Cases:");
    debugPrint("Days to add: $daysToAdd");
    debugPrint("Initial Scheduled Date: ${scheduledDate.toLocal()}");

    // CASE 1: Scheduling for today with future time
    if (daysToAdd == 0 && scheduledDate.isAfter(now)) {
      debugPrint(
          "\n✅ CASE 1: Scheduling for TODAY at ${scheduledDate.toLocal()}");
      _logTimeDifference(now, scheduledDate);
      return scheduledDate;
    }

    // CASE 2: Scheduling for today but time already passed
    if (daysToAdd == 0 && scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 7));
      debugPrint(
          "\n🔄 CASE 2: Time passed today, scheduling for NEXT WEEK at ${scheduledDate.toLocal()}");
      _logTimeDifference(now, scheduledDate);
      return scheduledDate;
    }

    // CASE 3: Scheduling for future day (same week)
    if (daysToAdd > 0 && daysToAdd < 7) {
      debugPrint(
          "\n⏭ CASE 3: Scheduling for ${_getDayName(weekday)} at ${scheduledDate.toLocal()}");
      _logTimeDifference(now, scheduledDate);
      return scheduledDate;
    }

    // CASE 4: Scheduling for next week
    debugPrint(
        "\n📅 CASE 4: Scheduling for NEXT WEEK ${_getDayName(weekday)} at ${scheduledDate.toLocal()}");
    _logTimeDifference(now, scheduledDate);
    return scheduledDate;
  }

  String _getDayName(int weekday) {
    const days = [
      'Sunday',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday'
    ];
    return days[weekday % 7];
  }

  void _logTimeDifference(tz.TZDateTime now, tz.TZDateTime scheduledDate) {
    final difference = scheduledDate.difference(now);
    debugPrint("⏳ Time Until Notification: "
        "${difference.inDays}d ${difference.inHours % 24}h ${difference.inMinutes % 60}m");
    debugPrint("═" * 50 + "\n");
  }

  Future<void> cancelAllNotifications() async {
    debugPrint("🗑️ Cancelling all notifications...");
    await _notificationsPlugin.cancelAll();
  }

  Future<void> cancelNotificationForDay(String dayName) async {
    final id = _generateNotificationId(dayName);
    debugPrint("🗑️ Cancelling notification for day: $dayName (ID: $id)");
    await _notificationsPlugin.cancel(id);
  }

  // Test methods
  Future<void> testImmediateNotification() async {
    await _notificationsPlugin.show(
      9998,
      'TEST Immediate Notification',
      'This should appear immediately',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'workout_reminder_channel',
          'Workout Reminders',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
    );
    debugPrint("TEST notification should appear immediately");
  }

  Future<void> scheduleTestNotification() async {
    if (!_isInitialized) await initialize();

    final now = tz.TZDateTime.now(tz.local);
    final testTime = now
        .add(const Duration(seconds: 60)); // Reduced to 30 seconds for testing

    // Notification details with full configuration
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'high_importance_channel', // Same as channel ID
      'High Importance Notifications',
      channelDescription: 'This channel is used for important notifications',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
      playSound: true,
      enableVibration: true,
      visibility: NotificationVisibility.public,
      timeoutAfter: 0, // Never timeout
      autoCancel: false,
      ongoing: true,
      enableLights: true,
      ledColor: Colors.red,
      ledOnMs: 1000,
      ledOffMs: 500,
    );

    try {
      await _notificationsPlugin.zonedSchedule(
        9999,
        'TEST Scheduled Notification',
        'This should appear in 30 seconds',
        testTime,
        const NotificationDetails(
          android: androidPlatformChannelSpecifics,
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );
      debugPrint("✅ TEST notification scheduled for ${testTime.toLocal()}");
    } catch (e) {
      debugPrint("❌ Error scheduling test notification: $e");

      // Fallback to simple notification
      await _notificationsPlugin.show(
        9999,
        'TEST Fallback Notification',
        'Original scheduled notification failed',
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'high_importance_channel',
            'High Importance Notifications',
            importance: Importance.max,
          ),
        ),
      );
    }
  }

  Future<void> rescheduleAllNotifications(
      Map<String, TimeOfDay> reminders) async {
    await cancelAllNotifications();

    for (final entry in reminders.entries) {
      await scheduleWorkoutReminder(
        dayName: entry.key,
        time: entry.value,
      );
    }
  }
}
