import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tzData;
import 'package:flutter/material.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  late FlutterLocalNotificationsPlugin _notificationsPlugin;

  Future<void> initialize() async {
    _notificationsPlugin = FlutterLocalNotificationsPlugin();

    tzData.initializeTimeZones();
    _setLocalLocation();

    const AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: androidInitializationSettings,
    );

    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {},
    );
  }

  void _setLocalLocation() {
    try {
      tz.setLocalLocation(tz.local);
    } catch (e) {
      tz.setLocalLocation(tz.getLocation('UTC'));
    }
  }

  Future<void> scheduleWorkoutReminder({
    required int id,
    required String title,
    required String body,
    required TimeOfDay time,
    required List<int> days,
  }) async {
    final location = tz.local;

    for (final day in days) {
      var scheduledDate = _nextInstanceOfDayAndTime(day, time, location);

      await _notificationsPlugin.zonedSchedule(
        id + day,
        title,
        body,
        scheduledDate,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'workout_reminder_channel',
            'Workout Reminders',
            channelDescription: 'Notifications for workout reminders',
            importance: Importance.high,
            priority: Priority.high,
            playSound: true,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
      );
    }
  }

  tz.TZDateTime _nextInstanceOfDayAndTime(
    int dayOfWeek,
    TimeOfDay time,
    tz.Location location,
  ) {
    final now = tz.TZDateTime.now(location);
    var scheduledDate = tz.TZDateTime(
      location,
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    int currentDayOfWeek = scheduledDate.weekday;
    int daysToAdd = (dayOfWeek - currentDayOfWeek) % 7;
    daysToAdd = daysToAdd <= 0 ? daysToAdd + 7 : daysToAdd;

    scheduledDate = scheduledDate.add(Duration(days: daysToAdd));

    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 7));
    }

    return scheduledDate;
  }

  Future<void> cancelAllNotifications() async {
    await _notificationsPlugin.cancelAll();
  }

  Future<void> cancelNotificationsForDay(int day) async {
    await _notificationsPlugin.cancel(day);
  }
}
