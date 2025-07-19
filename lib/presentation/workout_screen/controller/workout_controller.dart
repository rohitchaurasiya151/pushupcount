// // // import '../../../core/app_export.dart';

// // // class WorkoutController extends GetxController {
// // //   RxInt selectedSetIndex = 0.obs;
// // //   RxList<bool> completedSets = <bool>[false, false, false].obs;
// // //   final int totalSets = 3;
// // //   final int reps = 11;

// // //   void selectSet(int index) {
// // //     selectedSetIndex.value = index;
// // //   }

// // //   void markSetCompleted(int index) {
// // //     if (index >= 0 && index < totalSets) {
// // //       completedSets[index] = true;
// // //     }
// // //   }

// // //   Future<void> completeSet(int index) async {
// // //     if (index >= 0 && index < totalSets) {
// // //       completedSets[index] = true;
// // //       if (index == totalSets - 1) {
// // //         selectedSetIndex.value = index;
// // //       }
// // //       update();
// // //     }
// // //   }

// // //   bool isSelected(int index) => selectedSetIndex.value == index;
// // //   bool isExpanded(int index) => selectedSetIndex.value == index;
// // //   bool isCompleted(int index) => completedSets[index];

// // //   bool get isWorkoutComplete =>
// // //       completedSets.every((element) => element == true);
// // // }

// // import 'package:flutter/material.dart';
// // import 'package:parag_s_application/core/utils/app_snackbar.dart';
// // import 'package:parag_s_application/service/hive_service.dart';

// // import '../../../core/app_export.dart';

// // class WorkoutController extends GetxController {
// //   RxInt selectedSetIndex = 0.obs;
// //   RxList<bool> completedSets = <bool>[false, false, false].obs;
// //   final int totalSets = 3;
// //   final int reps = 11;
// //   final HiveService hiveService = HiveService.instance;

// //   @override
// //   void onInit() {
// //     super.onInit();
// //     loadCompletedSets();
// //   }

// //   void loadCompletedSets() {
// //     completedSets.value = hiveService.getCompletedWorkoutSets();
// //   }

// //   Future<void> saveCompletedSets() async {
// //     await hiveService.saveCompletedWorkoutSets(completedSets);
// //   }

// //   void selectSet(int index) {
// //     selectedSetIndex.value = index;
// //   }

// //   bool isSelected(int index) => selectedSetIndex.value == index;
// //   bool isExpanded(int index) => selectedSetIndex.value == index;
// //   bool isCompleted(int index) => completedSets[index];

// //   bool get isWorkoutComplete =>
// //       completedSets.every((element) => element == true);

// //   void markSetCompleted(int index) {
// //     if (index >= 0 && index < totalSets) {
// //       completedSets[index] = true;
// //     }
// //   }

// //   Future<void> completeSet(int index) async {
// //     if (index > 0 && !completedSets[index - 1]) {
// //       // AppSnackbar().showError("Set ${index} must be completed to continue.");
// //       AppSnackbar()
// //           .showError("The previous set must be completed before continuing.");
// //       return;
// //     }

// //     if (index >= 0 && index < totalSets) {
// //       completedSets[index] = true;
// //       await saveCompletedSets();
// //       update();
// //     }
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:parag_s_application/core/utils/app_snackbar.dart';
// import 'package:parag_s_application/service/hive_service.dart';

// import '../../../core/app_export.dart';

// class WorkoutController extends GetxController {
//   RxInt selectedSetIndex = 0.obs;
//   RxList<bool> completedSets = <bool>[false, false, false].obs;
//   final int totalSets = 3;
//   final int reps = 11;
//   final HiveService hiveService = HiveService.instance;

//   @override
//   void onInit() {
//     debugPrint('[WorkoutController] onInit() called');
//     super.onInit();
//     loadCompletedSets();
//   }

//   void loadCompletedSets() {
//     debugPrint('[WorkoutController] Loading completed sets from Hive');
//     final loadedSets = hiveService.getCompletedWorkoutSets();
//     debugPrint('[WorkoutController] Loaded sets: $loadedSets');
//     completedSets.value = loadedSets;
//     debugPrint(
//         '[WorkoutController] Current completedSets: ${completedSets.value}');
//   }

//   Future<void> saveCompletedSets() async {
//     debugPrint('[WorkoutController] Saving completed sets to Hive');
//     debugPrint('[WorkoutController] Sets to save: ${completedSets.value}');
//     await hiveService.saveCompletedWorkoutSets(completedSets);
//     debugPrint('[WorkoutController] Completed sets saved successfully');
//   }

//   void selectSet(int index) {
//     debugPrint('[WorkoutController] Selecting set at index: $index');
//     selectedSetIndex.value = index;
//     debugPrint(
//         '[WorkoutController] New selectedSetIndex: ${selectedSetIndex.value}');
//   }

//   bool isSelected(int index) {
//     debugPrint('[WorkoutController] Checking if set $index is selected');
//     final result = selectedSetIndex.value == index;
//     debugPrint('[WorkoutController] Set $index selected: $result');
//     return result;
//   }

//   bool isExpanded(int index) {
//     debugPrint('[WorkoutController] Checking if set $index is expanded');
//     final result = selectedSetIndex.value == index;
//     debugPrint('[WorkoutController] Set $index expanded: $result');
//     return result;
//   }

//   bool isCompleted(int index) {
//     debugPrint('[WorkoutController] Checking if set $index is completed');
//     final result = completedSets[index];
//     debugPrint('[WorkoutController] Set $index completed: $result');
//     return result;
//   }

//   bool get isWorkoutComplete {
//     debugPrint('[WorkoutController] Checking if workout is complete');
//     final result = completedSets.every((element) => element == true);
//     debugPrint('[WorkoutController] Workout complete: $result');
//     return result;
//   }

//   void markSetCompleted(int index) {
//     debugPrint('[WorkoutController] Marking set $index as completed');
//     if (index >= 0 && index < totalSets) {
//       completedSets[index] = true;
//       debugPrint(
//           '[WorkoutController] Set $index marked completed. New state: ${completedSets.value}');
//     } else {
//       debugPrint(
//           '[WorkoutController] Invalid index $index for markSetCompleted');
//     }
//   }

//   Future<void> completeSet(int index) async {
//     debugPrint('[WorkoutController] Attempting to complete set $index');

//     if (index > 0 && !completedSets[index - 1]) {
//       debugPrint(
//           '[WorkoutController] Cannot complete set $index - previous set not completed');
//       AppSnackbar()
//           .showError("The previous set must be completed before continuing.");
//       return;
//     }

//     if (index >= 0 && index < totalSets) {
//       debugPrint('[WorkoutController] Marking set $index as completed');
//       completedSets[index] = true;
//       await saveCompletedSets();
//       update();
//       debugPrint(
//           '[WorkoutController] Set $index completed successfully. New state: ${completedSets.value.toString()}');
//     } else {
//       debugPrint('[WorkoutController] Invalid index $index for completeSet');
//     }
//   }
// }

import 'package:flutter/material.dart';
import 'package:parag_s_application/core/utils/app_snackbar.dart';
import 'package:parag_s_application/service/hive_service.dart';

import '../../../core/app_export.dart';

class WorkoutController extends GetxController {
  RxInt selectedSetIndex = 0.obs;
  RxList<bool> completedSets = <bool>[false, false, false].obs;
  RxInt currentWeek = 1.obs; // Add currentWeek
  final int totalSets = 3;
  final int reps = 11;
  final HiveService hiveService = HiveService.instance;

  @override
  void onInit() {
    debugPrint('[WorkoutController] onInit() called');
    super.onInit();
    loadCompletedSets();
    currentWeek.value = hiveService.getCurrentWeek(); // Load current week
    debugPrint('[WorkoutController] Current week: ${currentWeek.value}');
  }

  void loadCompletedSets() {
    debugPrint('[WorkoutController] Loading completed sets from Hive');
    final loadedSets = hiveService.getCompletedWorkoutSets();
    completedSets.value = loadedSets;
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

  // Future<void> finishWorkout() async {
  //   if (isWorkoutComplete) {
  //     // Reset sets for the next workout
  //     completedSets.value = [false, false, false];
  //     await saveCompletedSets();

  //     // Increment week
  //     currentWeek.value += 1;
  //     await hiveService.saveCurrentWeek(currentWeek.value);

  //     // Reset selection to first set
  //     selectSet(0);
  //   }
  // }
  Future<void> finishWorkout() async {
    if (isWorkoutComplete) {
      // Reset sets for the next workout
      completedSets.value = [false, false, false];
      await saveCompletedSets();

      // Increment week
      currentWeek.value += 1;
      await hiveService.saveCurrentWeek(currentWeek.value);

      // Reset selection to first set
      selectSet(0);

      // Show success message
      AppSnackbar()
          .showSuccess("Workout completed! Week $currentWeek started.");
    } else {
      AppSnackbar().showError("Please complete all sets before finishing.");
    }
  }

  // Get workout week progress string
  String get workoutWeekProgress =>
      "Workout ${selectedSetIndex.value + 1} of Week ${currentWeek.value}";

  String get completedWeeksStatus {
    final completedWeeks = currentWeek.value - 1;
    return "$completedWeeks";
  }
}
