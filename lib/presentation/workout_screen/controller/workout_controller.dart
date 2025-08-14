import 'dart:core';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pushcount/core/utils/app_snackbar.dart';
import 'package:pushcount/core/utils/app_string.dart';
import 'package:pushcount/presentation/setting/controller/setting_controller.dart';
import 'package:pushcount/service/hive_service.dart';
import '../../../core/app_export.dart';

class WorkoutController extends GetxController {
  RxInt selectedSetIndex = 0.obs;
  RxList<bool> completedSets = <bool>[false, false, false].obs;
  RxInt currentWeek = 1.obs;
  final int totalSets = 3;
  final int reps = 11;

  final HiveService hiveService = HiveService.instance;
  final SettingsController settingsController = Get.put(SettingsController());

  RxInt currentDayIndex = 0.obs;
  RxList<String> workoutDays = <String>[].obs;
  RxBool isTodayWorkoutCompleted = false.obs;
  RxString lastCompletedWorkoutDay = ''.obs;
  RxList<bool> completedDays = <bool>[].obs;

  @override
  void onInit() {
    super.onInit();

    loadWorkoutDays();
    loadCompletedSets();
    currentWeek.value = hiveService.getCurrentWeek();
    debugPrint(
        "[WorkoutController] onInit -> currentWeek=${currentWeek.value}");

    initializeCompletedDays();
    loadLastCompletedDay();

    _syncCurrentDayIndexWithToday();

    checkWeekTransition();
  }

  Future<void> checkWeekTransition() async {
    final today = getCurrentDay();
    final lastCompleted = await hiveService.getLastCompletedDay();

    if (today == 'Monday' &&
        (lastCompleted == null || !isSameWeek(lastCompleted, today))) {
      completedDays.value = List.filled(workoutDays.length, false);
      await saveCompletedDays();
      debugPrint(
          '[WorkoutController] checkWeekTransition -> reset completedDays for new week');
    }
  }

  bool isSameWeek(String lastDay, String currentDay) {
    return _dayToIndex(lastDay) <= _dayToIndex(currentDay);
  }

  void initializeCompletedDays() {
    completedDays.value = List.filled(workoutDays.length, false);
    loadCompletedDays();
  }

  Future<void> loadCompletedDays() async {
    final loadedDays = await hiveService.getCompletedWorkoutDays();
    if (loadedDays.isNotEmpty && loadedDays.length == workoutDays.length) {
      completedDays.value = loadedDays;
      debugPrint('[WorkoutController] loadCompletedDays -> $completedDays');
    } else {
      debugPrint(
          '[WorkoutController] loadCompletedDays -> using fresh defaults');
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
    debugPrint(
        '[WorkoutController] loadLastCompletedDay -> last=${lastCompletedWorkoutDay.value}  todayDone=${isTodayWorkoutCompleted.value}');
  }

  String getCurrentDay() {
    return DateFormat('EEEE').format(DateTime.now());
  }

  void loadWorkoutDays() {
    workoutDays.value = settingsController.selectedDays;
    if (workoutDays.isEmpty) {
      workoutDays.value = ['Monday', 'Wednesday', 'Friday'];
      hiveService.saveSelectedDays(workoutDays);
      debugPrint('[WorkoutController] loadWorkoutDays -> defaulted to M/W/F');
    } else {
      debugPrint(
          '[WorkoutController] loadWorkoutDays -> from settings: $workoutDays');
    }
  }

  String get nextWorkoutDay {
    final currentDayName = getCurrentDay();
    final currentDayIdx = _dayToIndex(currentDayName);

    if (currentDayIdx == -1) {
      return workoutDays.isNotEmpty ? workoutDays.first : 'No workout days';
    }

    final sortedDays = workoutDays.toSet().toList()
      ..sort((a, b) => _dayToIndex(a).compareTo(_dayToIndex(b)));

    for (final day in sortedDays) {
      final idx = _dayToIndex(day);
      if (idx > currentDayIdx) {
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
      'sun': 6,
    };
    return dayMap[dayName] ?? -1;
  }

  bool get isLastDay => currentDayIndex.value == workoutDays.length - 1;
  bool get isLastSet => selectedSetIndex.value == totalSets - 1;
  bool get isDayComplete => completedSets.every((element) => element);
  String get currentDayName => workoutDays.isEmpty
      ? ''
      : workoutDays[currentDayIndex.value.clamp(0, workoutDays.length - 1)];

  Future<void> finishDay() async {
    if (!isTodayWorkoutDay) {
      AppSnackbar().showError(
        "${AppStrings.todayIsNotWorkoutDay} ${getFullDayName(nextWorkoutDay)}",
      );
      return;
    }

    if (!isDayComplete) {
      AppSnackbar().showError("${AppStrings.completeAllSet}");
      return;
    }

    final currentDay = getCurrentDay();
    final dayIndex = workoutDays.indexWhere(
      (day) => _dayToIndex(day) == _dayToIndex(currentDay),
    );

    if (dayIndex == -1) {
      AppSnackbar().showError("${AppStrings.invalidWorkoutDay}");
      return;
    }
    if (dayIndex >= 0 && dayIndex < completedDays.length) {
      completedDays[dayIndex] = true;
      await saveCompletedDays();

      lastCompletedWorkoutDay.value = currentDay;
      isTodayWorkoutCompleted.value = true;
      await hiveService.saveLastCompletedDay(currentDay);

      completedSets.value = [false, false, false];
      await saveCompletedSets();

      bool allDaysCompleted = true;
      for (int i = 0; i < workoutDays.length; i++) {
        if (i < completedDays.length && !completedDays[i]) {
          allDaysCompleted = false;
          break;
        }
      }

      if (allDaysCompleted) {
        await _startNewWeek();
      } else {
        final nextDayIndex = (dayIndex + 1) % workoutDays.length;
        currentDayIndex.value = nextDayIndex;
        final nextDay = workoutDays[nextDayIndex];
        final fullDayName = getFullDayName(nextDay);
        AppSnackbar().showSuccess(
            "${AppStrings.workoutCompletedSeeYouOn}${fullDayName}!");
      }

      selectSet(0);
      update();
    } else {
      debugPrint(
          '[WorkoutController] finishDay -> dayIndex out of bounds: $dayIndex');
      AppSnackbar().showError("${AppStrings.invalidWorkoutDay}");
    }
  }

  Future<void> _startNewWeek() async {
    currentWeek.value += 1;
    await hiveService.saveCurrentWeek(currentWeek.value);

    completedDays.value = List.filled(workoutDays.length, false);
    await saveCompletedDays();

    currentDayIndex.value = 0;
    completedSets.value = [false, false, false];
    await saveCompletedSets();

    AppSnackbar().showSuccess(
      "${AppStrings.week} ${currentWeek.value - 1} ${AppStrings.completedStrtingWeek} ${currentWeek.value}",
    );
  }

  void loadCompletedSets() {
    completedSets.value = hiveService.getCompletedWorkoutSets();
    if (completedSets.length != totalSets) {
      completedSets.value = List<bool>.filled(totalSets, false);
    }
    debugPrint('[WorkoutController] loadCompletedSets -> $completedSets');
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
        "${AppStrings.todayIsNotWorkoutDay} ${getFullDayName(nextWorkoutDay)}",
      );
      return;
    }

    if (isTodayWorkoutCompleted.value) {
      AppSnackbar().showError(
        "${AppStrings.todaysWorkoutComplete} ${getFullDayName(nextWorkoutDay)}",
      );
      return;
    }

    if (index > 0 && !completedSets[index - 1]) {
      AppSnackbar().showError(
        "${AppStrings.previousSetMustBeComplete}",
      );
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
        "${AppStrings.todayIsNotWorkoutDay} ${getFullDayName(nextDay)}",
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
      debugPrint(
          "[WorkoutController] Workout complete, resetting -> advancing week");
      await _startNewWeek();
      selectSet(0);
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
    debugPrint("[WorkoutController] checkWeekProgress: $progress");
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
        '[WorkoutController] Resetting selected days to default (Monday, Wednesday, Friday)...');

    try {
      workoutDays.value = [
        'Monday',
        "Tuesday",
        'Wednesday',
        'Thursday',
        'Friday',
        'Saturday',
        'Sunday'
      ];
      debugPrint(
          '[WorkoutController] Local workout days reset to: $workoutDays');

      await hiveService.saveSelectedDays(workoutDays);
      debugPrint('[WorkoutController] Saved to Hive storage');

      settingsController.selectedDays.value = workoutDays;
      debugPrint('[WorkoutController] Updated settings controller');

      currentDayIndex.value = 0;
      completedSets.value = [false, false, false];
      await saveCompletedSets();
      debugPrint('[WorkoutController] Reset workout progress tracking');
    } catch (e) {
      debugPrint('[WorkoutController] Error resetting days: $e');
      AppSnackbar().showError("${AppStrings.failedToResetWorkoutSchedule}");
      rethrow;
    }
  }

  void _syncCurrentDayIndexWithToday() {
    if (workoutDays.isEmpty) {
      currentDayIndex.value = 0;
      return;
    }
    final today = getCurrentDay();
    final idx =
        workoutDays.indexWhere((d) => _dayToIndex(d) == _dayToIndex(today));
    if (idx != -1) {
      currentDayIndex.value = idx;
    } else {
      currentDayIndex.value =
          currentDayIndex.value.clamp(0, workoutDays.length - 1);
    }
  }

  String getFullDayName(String day) {
    const fullDayNames = {
      'Mon': 'Monday',
      'mon': 'Monday',
      'Monday': 'Monday',
      'monday': 'Monday',
      'Tue': 'Tuesday',
      'tue': 'Tuesday',
      'Tuesday': 'Tuesday',
      'tuesday': 'Tuesday',
      'Wed': 'Wednesday',
      'wed': 'Wednesday',
      'Wednesday': 'Wednesday',
      'wednesday': 'Wednesday',
      'Thu': 'Thursday',
      'thu': 'Thursday',
      'Thursday': 'Thursday',
      'thursday': 'Thursday',
      'Fri': 'Friday',
      'fri': 'Friday',
      'Friday': 'Friday',
      'friday': 'Friday',
      'Sat': 'Saturday',
      'sat': 'Saturday',
      'Saturday': 'Saturday',
      'saturday': 'Saturday',
      'Sun': 'Sunday',
      'sun': 'Sunday',
      'Sunday': 'Sunday',
      'sunday': 'Sunday',
    };
    return fullDayNames[day] ?? day;
  }
}
// import 'dart:core';

// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:pushcount/core/utils/app_snackbar.dart';
// import 'package:pushcount/core/utils/app_string.dart';
// import 'package:pushcount/presentation/setting/controller/setting_controller.dart';
// import 'package:pushcount/service/hive_service.dart';

// import '../../../core/app_export.dart';

// class WorkoutController extends GetxController {
//   RxInt selectedSetIndex = 0.obs;
//   RxList<bool> completedSets = <bool>[false, false, false].obs;
//   RxInt currentWeek = 1.obs;
//   final int totalSets = 3;
//   final int reps = 11;

//   final HiveService hiveService = HiveService.instance;
//   final SettingsController settingsController = Get.put(SettingsController());

//   RxInt currentDayIndex = 0.obs;
//   RxList<String> workoutDays = <String>[].obs;
//   RxBool isTodayWorkoutCompleted = false.obs;
//   RxString lastCompletedWorkoutDay = ''.obs;
//   RxList<bool> completedDays = <bool>[].obs;

//   @override
//   void onInit() {
//     super.onInit();

//     loadWorkoutDays();
//     loadCompletedSets();
//     currentWeek.value = hiveService.getCurrentWeek();
//     debugPrint(
//         "[WorkoutController] onInit -> currentWeek=${currentWeek.value}");

//     initializeCompletedDays();
//     loadLastCompletedDay();

//     _syncCurrentDayIndexWithToday();

//     checkWeekTransition();
//   }

//   Future<void> checkWeekTransition() async {
//     final today = getCurrentDay();
//     final lastCompleted = await hiveService.getLastCompletedDay();

//     if (today == 'Monday' &&
//         (lastCompleted == null || !isSameWeek(lastCompleted, today))) {
//       completedDays.value = List.filled(workoutDays.length, false);
//       await saveCompletedDays();
//       debugPrint(
//           '[WorkoutController] checkWeekTransition -> reset completedDays for new week');
//     }
//   }

//   bool isSameWeek(String lastDay, String currentDay) {
//     return _dayToIndex(lastDay) <= _dayToIndex(currentDay);
//   }

//   void initializeCompletedDays() {
//     completedDays.value = List.filled(workoutDays.length, false);
//     loadCompletedDays();
//   }

//   Future<void> loadCompletedDays() async {
//     final loadedDays = await hiveService.getCompletedWorkoutDays();
//     if (loadedDays.isNotEmpty && loadedDays.length == workoutDays.length) {
//       completedDays.value = loadedDays;
//       debugPrint('[WorkoutController] loadCompletedDays -> $completedDays');
//     } else {
//       debugPrint(
//           '[WorkoutController] loadCompletedDays -> using fresh defaults');
//     }
//   }

//   Future<void> saveCompletedDays() async {
//     await hiveService.saveCompletedWorkoutDays(completedDays);
//   }

//   Future<void> loadLastCompletedDay() async {
//     lastCompletedWorkoutDay.value =
//         await hiveService.getLastCompletedDay() ?? '';
//     isTodayWorkoutCompleted.value =
//         lastCompletedWorkoutDay.value == getCurrentDay();
//     debugPrint(
//         '[WorkoutController] loadLastCompletedDay -> last=${lastCompletedWorkoutDay.value}  todayDone=${isTodayWorkoutCompleted.value}');
//   }

//   String getCurrentDay() {
//     return DateFormat('EEEE').format(DateTime.now());
//   }

//   void loadWorkoutDays() {
//     workoutDays.value = settingsController.selectedDays;
//     if (workoutDays.isEmpty) {
//       workoutDays.value = ['Monday', 'Wednesday', 'Friday'];
//       hiveService.saveSelectedDays(workoutDays);
//       debugPrint('[WorkoutController] loadWorkoutDays -> defaulted to M/W/F');
//     } else {
//       debugPrint(
//           '[WorkoutController] loadWorkoutDays -> from settings: $workoutDays');
//     }
//   }

//   String get nextWorkoutDay {
//     final currentDayName = getCurrentDay();
//     final currentDayIdx = _dayToIndex(currentDayName);

//     if (currentDayIdx == -1) {
//       return workoutDays.isNotEmpty ? workoutDays.first : 'No workout days';
//     }

//     final sortedDays = workoutDays.toSet().toList()
//       ..sort((a, b) => _dayToIndex(a).compareTo(_dayToIndex(b)));

//     for (final day in sortedDays) {
//       final idx = _dayToIndex(day);
//       if (idx > currentDayIdx) {
//         return day;
//       }
//     }
//     return sortedDays.isNotEmpty ? sortedDays.first : 'No workout days';
//   }

//   bool get isTodayWorkoutDay {
//     if (workoutDays.isEmpty) return false;
//     final today = getCurrentDay();
//     return workoutDays.any((day) => _dayToIndex(day) == _dayToIndex(today));
//   }

//   int _dayToIndex(String dayName) {
//     const dayMap = {
//       'monday': 0,
//       'Monday': 0,
//       'Mon': 0,
//       'mon': 0,
//       'tuesday': 1,
//       'Tuesday': 1,
//       'Tue': 1,
//       'tue': 1,
//       'tues': 1,
//       'wednesday': 2,
//       'Wednesday': 2,
//       'wed': 2,
//       'Wed': 2,
//       'thursday': 3,
//       'Thursday': 3,
//       'thu': 3,
//       'Thu': 3,
//       'thur': 3,
//       'thurs': 3,
//       'friday': 4,
//       'Friday': 4,
//       'Fri': 4,
//       'fri': 4,
//       'saturday': 5,
//       'Saturday': 5,
//       'sat': 5,
//       'Sat': 5,
//       'sunday': 6,
//       'Sunday': 6,
//       'Sun': 6,
//       'sun': 6,
//     };
//     return dayMap[dayName] ?? -1;
//   }

//   bool get isLastDay => currentDayIndex.value == workoutDays.length - 1;
//   bool get isLastSet => selectedSetIndex.value == totalSets - 1;
//   bool get isDayComplete => completedSets.every((element) => element);
//   String get currentDayName => workoutDays.isEmpty
//       ? ''
//       : workoutDays[currentDayIndex.value.clamp(0, workoutDays.length - 1)];

//   Future<void> finishDay() async {
//     if (!isTodayWorkoutDay) {
//       AppSnackbar().showError(
//         "${AppStrings.todayIsNotWorkoutDay} $nextWorkoutDay",
//       );
//       return;
//     }

//     if (!isDayComplete) {
//       AppSnackbar().showError("${AppStrings.completeAllSet}");
//       return;
//     }

//     final currentDay = getCurrentDay();
//     final dayIndex = workoutDays.indexWhere(
//       (day) => _dayToIndex(day) == _dayToIndex(currentDay),
//     );

//     if (dayIndex == -1) {
//       AppSnackbar().showError("${AppStrings.invalidWorkoutDay}");
//       return;
//     }

//     completedDays[dayIndex] = true;
//     await saveCompletedDays();

//     lastCompletedWorkoutDay.value = currentDay;
//     isTodayWorkoutCompleted.value = true;
//     await hiveService.saveLastCompletedDay(currentDay);

//     completedSets.value = [false, false, false];
//     await saveCompletedSets();

//     bool allDaysCompleted = true;
//     for (int i = 0; i < workoutDays.length; i++) {
//       if (!completedDays[i]) {
//         allDaysCompleted = false;
//         break;
//       }
//     }

//     if (allDaysCompleted) {
//       await _startNewWeek();
//     } else {
//       final nextDayIndex = (dayIndex + 1) % workoutDays.length;
//       currentDayIndex.value = nextDayIndex;
//       AppSnackbar().showSuccess(
//           "${AppStrings.workourCompleteNextWorkoutOn} ${workoutDays[nextDayIndex]}");
//     }

//     selectSet(0);
//     update();
//   }

//   Future<void> _startNewWeek() async {
//     currentWeek.value += 1;
//     await hiveService.saveCurrentWeek(currentWeek.value);

//     completedDays.value = List.filled(workoutDays.length, false);
//     await saveCompletedDays();

//     currentDayIndex.value = 0;
//     completedSets.value = [false, false, false];
//     await saveCompletedSets();

//     AppSnackbar().showSuccess(
//       "${AppStrings.week} ${currentWeek.value - 1} ${AppStrings.completedStrtingWeek} ${currentWeek.value}",
//     );
//   }

//   void loadCompletedSets() {
//     completedSets.value = hiveService.getCompletedWorkoutSets();
//     if (completedSets.length != totalSets) {
//       completedSets.value = List<bool>.filled(totalSets, false);
//     }
//     debugPrint('[WorkoutController] loadCompletedSets -> $completedSets');
//   }

//   Future<void> saveCompletedSets() async {
//     await hiveService.saveCompletedWorkoutSets(completedSets);
//   }

//   void selectSet(int index) {
//     selectedSetIndex.value = index;
//   }

//   bool isSelected(int index) => selectedSetIndex.value == index;
//   bool isExpanded(int index) => selectedSetIndex.value == index;
//   bool isCompleted(int index) => completedSets[index];
//   bool get isWorkoutComplete => completedSets.every((element) => element);

//   Future<void> completeSet(int index) async {
//     if (!isTodayWorkoutDay) {
//       AppSnackbar().showError(
//         "${AppStrings.todayIsNotWorkoutDay} $nextWorkoutDay",
//       );
//       return;
//     }

//     if (isTodayWorkoutCompleted.value) {
//       AppSnackbar().showError(
//         "${AppStrings.todaysWorkoutComplete} $nextWorkoutDay",
//       );
//       return;
//     }

//     if (index > 0 && !completedSets[index - 1]) {
//       AppSnackbar().showError(
//         "${AppStrings.previousSetMustBeComplete}",
//       );
//       return;
//     }

//     if (index >= 0 && index < totalSets) {
//       completedSets[index] = true;
//       await saveCompletedSets();
//       update();
//     }
//   }

//   Future<bool> validateWorkoutDay() async {
//     debugPrint("[WorkoutController] Validating workout day...");
//     if (!isTodayWorkoutDay) {
//       final nextDay = nextWorkoutDay;
//       debugPrint(
//           "[WorkoutController] Today is not workout day, next is $nextDay");
//       AppSnackbar().showError(
//         "${AppStrings.todayIsNotWorkoutDay} $nextDay",
//       );
//       return false;
//     }
//     debugPrint("[WorkoutController] Today is a valid workout day");
//     return true;
//   }

//   String get workoutProgress {
//     final progress =
//         "Day ${currentDayIndex.value + 1} of ${workoutDays.length} - $currentDayName";
//     debugPrint("[WorkoutController] workoutProgress: $progress");
//     return progress;
//   }

//   Future<void> finishWorkout() async {
//     debugPrint("[WorkoutController] finishWorkout() called");
//     if (isWorkoutComplete) {
//       debugPrint(
//           "[WorkoutController] Workout complete, resetting -> advancing week");
//       await _startNewWeek();
//       selectSet(0);
//     } else {
//       debugPrint(
//           "[WorkoutController] Cannot finish workout - not all sets completed");
//     }
//   }

//   String get workoutWeekProgress {
//     final progress =
//         "Workout ${selectedSetIndex.value + 1} of Week ${currentWeek.value}";
//     debugPrint("[WorkoutController] workoutWeekProgress: $progress");
//     return progress;
//   }

//   String get checkWeekProgress {
//     final progress = "${currentWeek.value}";
//     debugPrint("[WorkoutController] checkWeekProgress: $progress");
//     return progress;
//   }

//   String get currentSelectedSetIndex {
//     final text = "${selectedSetIndex.value + 1}";
//     debugPrint("[WorkoutController] currentSelectedSetIndex: $text");
//     return text;
//   }

//   String get completedWeeksStatus {
//     final completedWeeks = currentWeek.value - 1;
//     debugPrint("[WorkoutController] completedWeeksStatus: $completedWeeks");
//     return "$completedWeeks";
//   }

//   Future<void> resetSelectedDaysToDefault() async {
//     debugPrint(
//         '[WorkoutController] Resetting selected days to default (Monday, Wednesday, Friday)...');

//     try {
//       workoutDays.value = [
//         'Monday',
//         "Tuesday",
//         'Wednesday',
//         'Thursday',
//         'Friday',
//         'Saturday',
//         'Sunday'
//       ];
//       debugPrint(
//           '[WorkoutController] Local workout days reset to: $workoutDays');

//       await hiveService.saveSelectedDays(workoutDays);
//       debugPrint('[WorkoutController] Saved to Hive storage');

//       settingsController.selectedDays.value = workoutDays;
//       debugPrint('[WorkoutController] Updated settings controller');

//       currentDayIndex.value = 0;
//       completedSets.value = [false, false, false];
//       await saveCompletedSets();
//       debugPrint('[WorkoutController] Reset workout progress tracking');
//     } catch (e) {
//       debugPrint('[WorkoutController] Error resetting days: $e');
//       AppSnackbar().showError("${AppStrings.failedToResetWorkoutSchedule}");
//       rethrow;
//     }
//   }

//   void _syncCurrentDayIndexWithToday() {
//     if (workoutDays.isEmpty) {
//       currentDayIndex.value = 0;
//       return;
//     }
//     final today = getCurrentDay();
//     final idx =
//         workoutDays.indexWhere((d) => _dayToIndex(d) == _dayToIndex(today));
//     if (idx != -1) {
//       currentDayIndex.value = idx;
//     } else {
//       currentDayIndex.value =
//           currentDayIndex.value.clamp(0, workoutDays.length - 1);
//     }
//   }
// }
