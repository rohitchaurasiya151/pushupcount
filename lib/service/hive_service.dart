import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static final HiveService instance = HiveService._internal();
  HiveService._internal();

  static const String _boxName = 'pushupBox';
  static const String _currentPushupKey = 'currentPushup';
  static const String _goalPushupKey = 'goalPushup';
  static const String _onboardingCompletedKey = 'onboardingCompleted';
  static const String _selectedDaysKey = 'selectedDays';
  static const String _reminderTimesKey = 'reminderTimes';
  static const String _reminderTimesKeyForNotification = 'reminderTimes';
  static const String _notificationEnabledKey = 'notificationEnabled';

  late Box _box;
  Box get box => _box;

  Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox(_boxName);
  }

  Future<void> saveCurrentPushup(int value) async {
    await _box.put(_currentPushupKey, value);
  }

  int getCurrentPushup() {
    return _box.get(_currentPushupKey, defaultValue: 0);
  }

  Future<void> saveGoalPushup(int value) async {
    await _box.put(_goalPushupKey, value);
  }

  int getGoalPushup() {
    return _box.get(_goalPushupKey, defaultValue: 0);
  }

  Future<void> setOnboardingCompleted(bool completed) async {
    await _box.put(_onboardingCompletedKey, completed);
  }

  bool isOnboardingCompleted() {
    return _box.get(_onboardingCompletedKey, defaultValue: false);
  }

  Future<void> clearAllData() async {
    await _box.clear();
  }

  Future<void> saveSelectedDays(List<String> days) async {
    await _box.put(_selectedDaysKey, days);
  }

  List<String> getSelectedDays() {
    return List<String>.from(
        _box.get(_selectedDaysKey, defaultValue: ['Mon', 'Wed', 'Fri']));
  }

  Future<void> saveReminderTimes(Map<String, String> times) async {
    await _box.put(_reminderTimesKey, times);
  }

  Map<String, String> getReminderTimes() {
    return Map<String, String>.from(_box.get(_reminderTimesKey, defaultValue: {
      'Monday': '8:00 AM',
      'Wednesday': '8:00 AM',
      'Friday': '8:00 AM',
    }));
  }

  Future<void> resetOnboarding() async {
    await _box.put(_onboardingCompletedKey, false);
    await _box.put(_currentPushupKey, 0);
    await _box.put(_goalPushupKey, 0);
    await _box.put(_selectedDaysKey, ['Mon', 'Wed', 'Fri']);
    await _box.put(_reminderTimesKey, {
      'Monday': '8:00 AM',
      'Wednesday': '8:00 AM',
      'Friday': '8:00 AM',
    });
  }

  Future<void> setNotificationEnabled(bool enabled) async {
    await _box.put(_notificationEnabledKey, enabled);
  }

  bool isNotificationEnabled() {
    return _box.get(_notificationEnabledKey, defaultValue: false);
  }

  Future<void> saveReminderTimesForNotification(
      Map<String, TimeOfDay> times) async {
    final serialized = times.map((key, value) =>
        MapEntry(key, {'hour': value.hour, 'minute': value.minute}));
    await _box.put(_reminderTimesKeyForNotification, serialized);
  }

  Map<String, TimeOfDay> getReminderTimesForNotification() {
    final data = _box.get(_reminderTimesKeyForNotification, defaultValue: {});
    if (data is Map) {
      return data.map((key, value) => MapEntry(
          key, TimeOfDay(hour: value['hour'], minute: value['minute'])));
    }
    return {};
  }
}
