// import 'package:get/get.dart';
// import 'package:parag_s_application/core/utils/app_snackbar.dart';
// import 'package:parag_s_application/routes/pages.dart';
// import 'package:parag_s_application/service/hive_service.dart';
// import '../../../core/app_export.dart';

// class SettingsController extends GetxController {
//   final selectedDays = <String>[].obs;
//   final HiveService _hiveService = HiveService.instance;
//   RxBool isLoading = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     _loadSelectedDays();
//   }

//   void _loadSelectedDays() {
//     selectedDays.value = _hiveService.getSelectedDays();
//   }

//   void toggleDay(String dayKey) {
//     if (selectedDays.contains(dayKey)) {
//       if (selectedDays.length <= 2) {
//         AppSnackbar().showError(
//           "Select at least 2 training days",
//         );

//         return;
//       }
//       selectedDays.remove(dayKey);
//     } else {
//       selectedDays.add(dayKey);
//     }
//     _saveSelectedDays();
//   }

//   Future<void> _saveSelectedDays() async {
//     await _hiveService.saveSelectedDays(selectedDays);
//   }

//   List<String> getFullDayNames() {
//     return selectedDays.map((abbrev) {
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
//   }

//   Future<void> clearAllData() async {
//     try {
//       isLoading.value = true;
//       await _hiveService.clearAllDataAndResetStorage();
//       // Additional cleanup if needed
//       Get.offAllNamed(Routes.firstlandingScreen);
//     } catch (e) {
//       isLoading.value = false;
//       rethrow; // Let the caller handle the error
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parag_s_application/core/utils/app_snackbar.dart';
import 'package:parag_s_application/routes/pages.dart';
import 'package:parag_s_application/service/hive_service.dart';
import '../../../core/app_export.dart';

class SettingsController extends GetxController {
  final selectedDays = <String>[].obs;
  final HiveService _hiveService = HiveService.instance;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSelectedDays();
    // Set default days if none are selected
    if (selectedDays.isEmpty) {
      setDefaultDays();
    }
  }

  void _loadSelectedDays() {
    final loadedDays = _hiveService.getSelectedDays();
    if (loadedDays.isNotEmpty) {
      selectedDays.value = loadedDays;
    } else {
      setDefaultDays();
    }
  }

  void setDefaultDays() {
    selectedDays.value = ['Mon', 'Wed', 'Fri'];
    _saveSelectedDays();
    debugPrint("[SettingsController] Set default days: Mon, Wed, Fri");
  }

  void toggleDay(String dayKey) {
    if (selectedDays.contains(dayKey)) {
      if (selectedDays.length <= 2) {
        AppSnackbar().showError(
          "Select at least 2 training days",
        );
        return;
      }
      selectedDays.remove(dayKey);
    } else {
      selectedDays.add(dayKey);
    }
    _saveSelectedDays();
  }

  Future<void> _saveSelectedDays() async {
    await _hiveService.saveSelectedDays(selectedDays);
    debugPrint("[SettingsController] Saved selected days: $selectedDays");
  }

  List<String> getFullDayNames() {
    return selectedDays.map((abbrev) {
      switch (abbrev) {
        case 'Mon':
          return 'Monday';
        case 'Tue':
          return 'Tuesday';
        case 'Wed':
          return 'Wednesday';
        case 'Thu':
          return 'Thursday';
        case 'Fri':
          return 'Friday';
        case 'Sat':
          return 'Saturday';
        case 'Sun':
          return 'Sunday';
        default:
          return abbrev;
      }
    }).toList();
  }

  Future<void> clearAllData() async {
    try {
      isLoading.value = true;
      await _hiveService.clearAllDataAndResetStorage();
      await _hiveService.clearAndResetAllData();
      await _hiveService.clearAllData();

      setDefaultDays();
      Get.offAllNamed(Routes.firstlandingScreen);
    } catch (e) {
      isLoading.value = false;
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }
}
