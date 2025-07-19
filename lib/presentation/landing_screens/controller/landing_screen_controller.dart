// import 'package:get/get.dart';
// import 'package:parag_s_application/core/app_export.dart';
// import 'package:parag_s_application/core/utils/app_snackbar.dart';

// class LandingScreenController extends GetxController {
//   var currentPushup = ''.obs;
//   var goalPushup = ''.obs;

//   String? validateCurrentPushup(String value) {
//     if (value.isEmpty || int.tryParse(value) == null || int.parse(value) <= 0) {
//       showCustomSnackbar("Value must be greater than 0", SnackbarType.error);
//       return 'Value must be greater than 0';
//     }
//     return null;
//   }

//   String? validateGoal(String value) {
//     final current = int.tryParse(currentPushup.value) ?? 0;
//     if (value.isEmpty ||
//         int.tryParse(value) == null ||
//         int.parse(value) <= current) {
//       showCustomSnackbar(
//           "Goal must be greater than current max", SnackbarType.error);

//       return 'Goal must be greater than current max';
//     }
//     return null;
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parag_s_application/core/utils/app_snackbar.dart';
import 'package:parag_s_application/presentation/progress_screen/controller/progress_controller.dart';
import 'package:parag_s_application/service/hive_service.dart';

class LandingScreenController extends GetxController {
  var currentPushup = ''.obs;
  var goalPushup = ''.obs;
  var isFromSettings = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadInitialValues();
    _refreshProgressController();
  }

  Future<void> loadInitialValues() async {
    currentPushup.value = HiveService.instance.getCurrentPushup().toString();
    goalPushup.value = HiveService.instance.getGoalPushup().toString();
  }

  String? validateCurrentPushup(String value) {
    if (value.isEmpty || int.tryParse(value) == null || int.parse(value) <= 0) {
      AppSnackbar().showError("Value must be greater than 0");
      return 'Value must be greater than 0';
    }
    return null;
  }

  String? validateGoal(String value) {
    final current = int.tryParse(currentPushup.value) ?? 0;
    if (value.isEmpty ||
        int.tryParse(value) == null ||
        int.parse(value) <= current) {
      AppSnackbar().showError("Goal must be greater than current max");

      return 'Goal must be greater than current max';
    }
    return null;
  }

  Future<void> saveCurrentPushup(String value) async {
    int intValue = int.parse(value);
    await HiveService.instance.saveCurrentPushup(intValue);
    currentPushup.value = value;
    debugPrint(
        '[Landing] saveCurrentPushup DONE Hive=${HiveService.instance.getCurrentPushup()} obs=${currentPushup.value}');
    _refreshProgressController();
  }

  Future<void> saveGoalPushup(String value) async {
    int intValue = int.parse(value);
    await HiveService.instance.saveGoalPushup(intValue);
    goalPushup.value = value;

    debugPrint(
        '[Landing] saveGoalPushup DONE Hive=${HiveService.instance.getGoalPushup()} obs=${goalPushup.value}');

    _refreshProgressController();
  }

  void _refreshProgressController() {
    if (Get.isRegistered<ProgressController>()) {
      Get.find<ProgressController>().reloadFromHive();
    }
  }
}
