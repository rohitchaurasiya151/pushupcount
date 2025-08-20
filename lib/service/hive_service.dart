import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:pushcount/presentation/subscription/model/purchase_model.dart';

class HiveService {
  static final HiveService instance = HiveService._internal();
  HiveService._internal();

  Future<Box<E>> _openBox<E>(String boxName) async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<E>(boxName);
    } else {
      return await Hive.openBox(boxName);
    }
  }

  static const String _purchaseBoxName = "purchases";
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
  static const String _completedWorkoutsKeyPrefix = 'completed_workouts_week_';
  static const String _lastActiveSetKey = 'lastActiveSetIndex';

  static const String _userAccessName = "userAccessBox";
  static const String _trialStartKey = "trialStart";
  static const String _isPurchasedKey = "isPurchased";

  late Box _box;
  late Box<PurchaseModel> _purchaseBox;
  Box get box => _box;
  Box<PurchaseModel> get purchaseBox => _purchaseBox;

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(PurchaseModelAdapter()); // Register model
    _box = await Hive.openBox(_boxName);

    _purchaseBox = await Hive.openBox<PurchaseModel>(_purchaseBoxName); // Open box (like DB table)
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
    return List<String>.from(_box.get(_selectedDaysKey, defaultValue: ['Mon', 'Wed', 'Fri']));
  }

  Future<void> saveReminderTimes(Map<String, TimeOfDay> times) async {
    final serialized =
        times.map((key, value) => MapEntry(key, {'hour': value.hour, 'minute': value.minute}));
    await _box.put(_reminderTimesKey, serialized);
  }

  Future<Map<String, TimeOfDay>> getReminderTimes() async {
    final data = _box.get(_reminderTimesKey, defaultValue: {});

    if (data is Map) {
      return data.map(
          (key, value) => MapEntry(key, TimeOfDay(hour: value['hour'], minute: value['minute'])));
    }
    return {};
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

  Future<void> saveReminderTimesForNotification(Map<String, TimeOfDay> times) async {
    final serialized =
        times.map((key, value) => MapEntry(key, {'hour': value.hour, 'minute': value.minute}));
    await _box.put(_reminderTimesKeyForNotification, serialized);
  }

  Map<String, TimeOfDay> getReminderTimesForNotification() {
    final data = _box.get(_reminderTimesKeyForNotification, defaultValue: {});
    if (data is Map) {
      return data.map(
          (key, value) => MapEntry(key, TimeOfDay(hour: value['hour'], minute: value['minute'])));
    }
    return {};
  }

  Future<void> saveCompletedWorkoutSets(List<bool> completedSets) async {
    await _box.put(_completedWorkoutSetsKey, completedSets);
  }

  List<bool> getCompletedWorkoutSets() {
    return List<bool>.from(_box.get(_completedWorkoutSetsKey, defaultValue: [false, false, false]));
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
      await _box.clear();

      await Future.wait([
        saveCurrentPushup(0),
        saveGoalPushup(0),
        setOnboardingCompleted(false),
        saveSelectedDays(['Monday', 'Wednesday', 'Friday']),
        saveReminderTimesForNotification({
          'Monday': const TimeOfDay(hour: 8, minute: 0),
          'Wednesday': const TimeOfDay(hour: 8, minute: 0),
          'Friday': const TimeOfDay(hour: 8, minute: 0),
        }),
        setNotificationEnabled(false),
        saveCompletedWorkoutSets([false, false, false]),
        saveCurrentWeek(1),
        saveCurrentWorkoutInWeek(1),
      ]);
    } catch (e) {
      debugPrint('Error resetting Hive storage: $e');
      throw Exception('Failed to reset Hive storage: $e');
    }
  }

  Future<void> saveLastCompletedDay(String day) async {
    final box = await _openBox(_boxName);
    await box.put('last_completed_day', day);
  }

  Future<String?> getLastCompletedDay() async {
    final box = await _openBox(_boxName);
    return box.get('last_completed_day');
  }

  Future<void> saveCompletedWorkoutDays(List<bool> completedDays) async {
    final box = await _openBox('workout_data');
    await box.put('completed_days', completedDays);
  }

  Future<List<bool>> getCompletedWorkoutDays() async {
    final box = await _openBox('workout_data');
    return box.get('completed_days', defaultValue: <bool>[]);
  }

  Future<void> saveNotificationSettings(Map<String, dynamic> settings) async {
    final box = await _openBox('notification_settings');
    await box.put('settings', settings);
  }

  Future<Map<String, dynamic>> getNotificationSettings() async {
    final box = await _openBox('notification_settings');
    return Map<String, dynamic>.from(box.get('settings', defaultValue: {}));
  }

  List<String> getCompletedWorkoutsForWeek(int week) {
    return List<String>.from(
        _box.get('$_completedWorkoutsKeyPrefix$week', defaultValue: <String>[]));
  }

  Future<void> saveLastActiveSetIndex(int index) async {
    await _box.put(_lastActiveSetKey, index);
  }

  Future<int?> getLastActiveSetIndex() async {
    return _box.get(_lastActiveSetKey);
  }

  Future<void> clearAndResetAllData() async {
    try {
      await _box.clear();

      await _box.putAll({
        _currentPushupKey: 0,
        _goalPushupKey: 0,
        _currentWeekKey: 1,
        _currentWorkoutInWeekKey: 1,
        _onboardingCompletedKey: false,
        _notificationEnabledKey: false,
        _selectedDaysKey: ['Monday', 'Wednesday', 'Friday'],
        _reminderTimesKey: {
          'Monday': {'hour': 8, 'minute': 0},
          'Wednesday': {'hour': 8, 'minute': 0},
          'Friday': {'hour': 8, 'minute': 0},
        },
        _completedWorkoutSetsKey: [false, false, false],
        _lastActiveSetKey: 0,
      });

      debugPrint('All Hive data cleared and reset to defaults');
    } catch (e) {
      debugPrint('Error resetting Hive data: $e');
      throw Exception('Failed to reset Hive data: $e');
    }
  }

  /// Save a purchase
  Future<void> savePurchase(PurchaseModel purchase) async {
    await _purchaseBox.put(purchase.productId, purchase);
  }

  /// Get a purchase by productId
  PurchaseModel? getPurchase(String productId) {
    return _purchaseBox.get(productId);
  }

  /// Check if purchased
  bool isPurchased() {
    final box = _purchaseBox;
    final purchase = box.get("30_days_sub");
    return purchase?.isPurchased ?? false;
  }

  /// Get all purchases
  List<PurchaseModel> getAllPurchases() {
    return _purchaseBox.values.toList();
  }

  /// Clear all purchases (use carefully)
  Future<void> clearPurchases() async {
    await _purchaseBox.clear();
  }

  /// ---- TRIAL METHODS ----
  Future<void> startTrial() async {
    if (!_box.containsKey(_trialStartKey)) {
      await _box.put(_trialStartKey, DateTime.now().toIso8601String());
    }
  }

  DateTime? getTrialStart() {
    final dateString = _box.get(_trialStartKey);
    if (dateString == null) return null;
    return DateTime.tryParse(dateString);
  }

  bool isTrialActive() {
    final start = getTrialStart();
    if (start == null) return false;
    return DateTime.now().difference(start).inDays < 7;
  }

  int getRemainingTrialDays() {
    final start = getTrialStart();
    if (start == null) return 0;
    final remaining = 7 - DateTime.now().difference(start).inDays;
    return remaining > 0 ? remaining : 0;
  }

  bool hasAccess() {
    return isPurchased() || isTrialActive();
  }
}
