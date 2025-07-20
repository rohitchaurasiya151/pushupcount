import 'dart:core';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:parag_s_application/core/utils/app_snackbar.dart';
import 'package:parag_s_application/presentation/setting/controller/setting_controller.dart';
import 'package:parag_s_application/service/hive_service.dart';

import '../../../core/app_export.dart';

class WorkoutController extends GetxController {
  RxInt selectedSetIndex = 0.obs;
  RxList<bool> completedSets = <bool>[false, false, false].obs;
  RxInt currentWeek = 1.obs;
  final int totalSets = 3;
  final int reps = 11;
  final HiveService hiveService = HiveService.instance;
  final SettingsController settingsController = Get.find<SettingsController>();
  RxInt currentDayIndex = 0.obs;
  RxList<String> workoutDays = <String>[].obs;
  RxBool isTodayWorkoutCompleted = false.obs;
  RxString lastCompletedWorkoutDay = ''.obs;
  RxList<bool> completedDays =
      <bool>[].obs; // Track completed days in current week

  @override
  void onInit() {
    super.onInit();
    getCurrentDay();
    loadCompletedSets();
    currentWeek.value = hiveService.getCurrentWeek();
    loadWorkoutDays();
    loadLastCompletedDay();
    initializeCompletedDays();
  }

  Future<void> checkWeekCompletion() async {
    if (completedDays.every((day) => day)) {
      // All days in week completed
      currentWeek.value += 1;
      await hiveService.saveCurrentWeek(currentWeek.value);

      // Reset all tracking for new week
      completedDays.value = List.filled(workoutDays.length, false);
      await saveCompletedDays();
      currentDayIndex.value = 0;
      completedSets.value = [false, false, false];
      await saveCompletedSets();

      AppSnackbar().showSuccess(
          "Week ${currentWeek.value - 1} completed! Starting Week $currentWeek");
    }
  }

  void initializeCompletedDays() {
    completedDays.value = List.filled(workoutDays.length, false);
    loadCompletedDays();
  }

  Future<void> loadCompletedDays() async {
    final loadedDays = await hiveService.getCompletedWorkoutDays();
    if (loadedDays.isNotEmpty && loadedDays.length == workoutDays.length) {
      completedDays.value = loadedDays;
    }
  }

  Future<void> saveCompletedDays() async {
    await hiveService.saveCompletedWorkoutDays(completedDays);
  }

  Future<void> loadLastCompletedDay() async {
    lastCompletedWorkoutDay.value =
        await hiveService.getLastCompletedDay() ?? '';
    isTodayWorkoutCompleted.value =
        lastCompletedWorkoutDay.value == getCurrentDay();
  }

  String getCurrentDay() {
    return DateFormat('EEEE').format(DateTime.now());
  }

  void loadWorkoutDays() {
    workoutDays.value = settingsController.selectedDays;
    if (workoutDays.isEmpty) {
      workoutDays.value = ['Monday', 'Wednesday', 'Friday'];
      hiveService.saveSelectedDays(workoutDays);
    }
  }

  String get nextWorkoutDay {
    final today = DateTime.now();
    debugPrint("Today => $today");
    final currentDayName = getCurrentDay();
    final currentDayIndex = _dayToIndex(currentDayName);

    if (currentDayIndex == -1) {
      return workoutDays.isNotEmpty ? workoutDays.first : 'No workout days';
    }

    final sortedDays = workoutDays.toSet().toList()
      ..sort((a, b) => _dayToIndex(a).compareTo(_dayToIndex(b)));

    for (var day in sortedDays) {
      final dayIndex = _dayToIndex(day);
      if (dayIndex > currentDayIndex) {
        return day;
      }
    }

    return sortedDays.isNotEmpty ? sortedDays.first : 'No workout days';
  }

  bool get isTodayWorkoutDay {
    if (workoutDays.isEmpty) return false;
    final today = getCurrentDay();
    return workoutDays.any((day) => _dayToIndex(day) == _dayToIndex(today));
  }

  int _dayToIndex(String dayName) {
    const dayMap = {
      'monday': 0,
      'Monday': 0,
      'Mon': 0,
      'mon': 0,
      'tuesday': 1,
      'Tuesday': 1,
      'Tue': 1,
      'tue': 1,
      'tues': 1,
      'wednesday': 2,
      'Wednesday': 2,
      'wed': 2,
      'Wed': 2,
      'thursday': 3,
      'Thursday': 3,
      'thu': 3,
      'Thu': 3,
      'thur': 3,
      'thurs': 3,
      'friday': 4,
      'Friday': 4,
      'Fri': 4,
      'fri': 4,
      'saturday': 5,
      'Saturday': 5,
      'sat': 5,
      'Sat': 5,
      'sunday': 6,
      'Sunday': 6,
      'Sun': 6,
      'sun': 6
    };
    return dayMap[dayName] ?? -1;
  }

  bool get isLastDay => currentDayIndex.value == workoutDays.length - 1;
  bool get isLastSet => selectedSetIndex.value == totalSets - 1;
  bool get isDayComplete => completedSets.every((element) => element);
  String get currentDayName => workoutDays[currentDayIndex.value];

  Future<void> finishDay() async {
    if (!isTodayWorkoutDay) {
      AppSnackbar().showError(
          "Today is not your workout day. Next workout is $nextWorkoutDay");
      return;
    }

    if (isDayComplete) {
      completedDays[currentDayIndex.value] = true;
      await saveCompletedDays();

      lastCompletedWorkoutDay.value = getCurrentDay();
      isTodayWorkoutCompleted.value = true;
      await hiveService.saveLastCompletedDay(lastCompletedWorkoutDay.value);

      completedSets.value = [false, false, false];
      await saveCompletedSets();

      if (completedDays.every((day) => day)) {
        currentWeek.value += 1;
        await hiveService.saveCurrentWeek(currentWeek.value);

        completedDays.value = List.filled(workoutDays.length, false);
        await saveCompletedDays();

        currentDayIndex.value = 0;
        AppSnackbar()
            .showSuccess("Week $currentWeek completed! Starting new week");
      } else {
        currentDayIndex.value =
            (currentDayIndex.value + 1) % workoutDays.length;
        AppSnackbar().showSuccess("Your workout is Done!");
      }

      selectSet(0);
    } else {
      AppSnackbar().showError("Please complete all sets before finishing.");
    }
  }

  void loadCompletedSets() {
    completedSets.value = hiveService.getCompletedWorkoutSets();
  }

  Future<void> saveCompletedSets() async {
    await hiveService.saveCompletedWorkoutSets(completedSets);
  }

  void selectSet(int index) {
    selectedSetIndex.value = index;
  }

  bool isSelected(int index) => selectedSetIndex.value == index;
  bool isExpanded(int index) => selectedSetIndex.value == index;
  bool isCompleted(int index) => completedSets[index];
  bool get isWorkoutComplete => completedSets.every((element) => element);

  Future<void> completeSet(int index) async {
    if (!isTodayWorkoutDay) {
      AppSnackbar().showError(
          "Today is not your workout day. Next workout is $nextWorkoutDay");
      return;
    }

    if (isTodayWorkoutCompleted.value) {
      AppSnackbar().showError(
          "Today's workout is already completed. Next workout is $nextWorkoutDay");
      return;
    }

    if (index > 0 && !completedSets[index - 1]) {
      AppSnackbar()
          .showError("The previous set must be completed before continuing.");
      return;
    }

    if (index >= 0 && index < totalSets) {
      completedSets[index] = true;
      await saveCompletedSets();
      update();
    }
  }

  Future<bool> validateWorkoutDay() async {
    debugPrint("[WorkoutController] Validating workout day...");
    if (!isTodayWorkoutDay) {
      final nextDay = nextWorkoutDay;
      debugPrint(
          "[WorkoutController] Today is not workout day, next is $nextDay");
      AppSnackbar().showError(
        "Today is not your workout day. Next workout is $nextDay",
      );
      return false;
    }
    debugPrint("[WorkoutController] Today is a valid workout day");
    return true;
  }

  String get workoutProgress {
    final progress =
        "Day ${currentDayIndex.value + 1} of ${workoutDays.length} - $currentDayName";
    debugPrint("[WorkoutController] workoutProgress: $progress");
    return progress;
  }

  Future<void> finishWorkout() async {
    debugPrint("[WorkoutController] finishWorkout() called");
    if (isWorkoutComplete) {
      debugPrint("[WorkoutController] Workout complete, resetting...");
      completedSets.value = [false, false, false];
      await saveCompletedSets();

      currentWeek.value += 1;
      await hiveService.saveCurrentWeek(currentWeek.value);

      selectSet(0);
      debugPrint(
          "[WorkoutController] Workout finished, moved to week ${currentWeek.value}");
    } else {
      debugPrint(
          "[WorkoutController] Cannot finish workout - not all sets completed");
    }
  }

  String get workoutWeekProgress {
    final progress =
        "Workout ${selectedSetIndex.value + 1} of Week ${currentWeek.value}";
    debugPrint("[WorkoutController] workoutWeekProgress: $progress");
    return progress;
  }

  String get checkWeekProgress {
    final progress = "${currentWeek.value}";
    debugPrint("[WorkoutController] workoutWeekProgress: $progress");
    return progress;
  }

  String get currentSelectedSetIndex {
    final text = "${selectedSetIndex.value + 1}";
    debugPrint("[WorkoutController] currentSelectedSetIndex: $text");
    return text;
  }

  String get completedWeeksStatus {
    final completedWeeks = currentWeek.value - 1;
    debugPrint("[WorkoutController] completedWeeksStatus: $completedWeeks");
    return "$completedWeeks";
  }

  Future<void> resetSelectedDaysToDefault() async {
    debugPrint(
        "[WorkoutController] Resetting selected days to default (Monday, Wednesday, Friday)...");

    try {
      workoutDays.value = ['Monday', 'Wednesday', 'Friday'];
      debugPrint(
          "[WorkoutController] Local workout days reset to: $workoutDays");

      await hiveService.saveSelectedDays(workoutDays);
      debugPrint("[WorkoutController] Saved to Hive storage");

      settingsController.selectedDays.value = workoutDays;
      debugPrint("[WorkoutController] Updated settings controller");

      currentDayIndex.value = 0;
      completedSets.value = [false, false, false];
      await saveCompletedSets();
      debugPrint("[WorkoutController] Reset workout progress tracking");

      AppSnackbar()
          .showSuccess("Workout schedule reset to: Monday, Wednesday, Friday");
    } catch (e) {
      debugPrint("[WorkoutController] Error resetting days: $e");
      AppSnackbar().showError("Failed to reset workout schedule");
      rethrow;
    }
  }
}
