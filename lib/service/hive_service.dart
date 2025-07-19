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
  static const String _completedWorkoutSetsKey = 'completedWorkoutSets';
  static const String _currentWeekKey = 'currentWeek';
  static const String _currentWorkoutInWeekKey = 'currentWorkoutInWeek';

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

  Future<void> saveCompletedWorkoutSets(List<bool> completedSets) async {
    await _box.put(_completedWorkoutSetsKey, completedSets);
  }

  List<bool> getCompletedWorkoutSets() {
    return List<bool>.from(_box
        .get(_completedWorkoutSetsKey, defaultValue: [false, false, false]));
  }

  Future<void> saveCurrentWeek(int week) async {
    await _box.put(_currentWeekKey, week);
  }

  int getCurrentWeek() {
    return _box.get(_currentWeekKey, defaultValue: 1);
  }

  Future<void> saveCurrentWorkoutInWeek(int workoutNumber) async {
    await _box.put(_currentWorkoutInWeekKey, workoutNumber);
  }

  int getCurrentWorkoutInWeek() {
    return _box.get(_currentWorkoutInWeekKey, defaultValue: 1);
  }

  Future<void> incrementWeek() async {
    final currentWeek = getCurrentWeek();
    await saveCurrentWeek(currentWeek + 1);
    await saveCurrentWorkoutInWeek(1);
  }

  Future<void> clearAllDataAndResetStorage() async {
    try {
      // Clear all data from the box
      await _box.clear();

      // Reset all default values
      await saveCurrentPushup(0);
      await saveGoalPushup(0);
      await setOnboardingCompleted(false);
      await saveSelectedDays(['Mon', 'Wed', 'Fri']);
      await saveReminderTimes({
        'Monday': '8:00 AM',
        'Wednesday': '8:00 AM',
        'Friday': '8:00 AM',
      });
      await saveReminderTimesForNotification({
        'Monday': TimeOfDay(hour: 8, minute: 0),
        'Wednesday': TimeOfDay(hour: 8, minute: 0),
        'Friday': TimeOfDay(hour: 8, minute: 0),
      });
      await setNotificationEnabled(false);
      await saveCompletedWorkoutSets([false, false, false]);
      await saveCurrentWeek(1);
      await saveCurrentWorkoutInWeek(1);

      debugPrint('All Hive data cleared and reset to defaults');
    } catch (e) {
      debugPrint('Error clearing Hive data: $e');
      throw Exception('Failed to clear Hive storage: $e');
    }
  }
}
