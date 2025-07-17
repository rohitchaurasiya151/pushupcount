// import '../../../core/app_export.dart';

// class SettingsController extends GetxController {
//   final selectedDays = <String>['Mon', 'Wed', 'Fri'].obs;

//   void toggleDay(String dayKey) {
//     if (selectedDays.contains(dayKey)) {
//       if (selectedDays.length <= 2) {
//         Get.snackbar('Minimum Days', 'Select at least 2 training days');
//         return;
//       }
//       selectedDays.remove(dayKey);
//     } else {
//       if (selectedDays.length >= 7) {
//         Get.snackbar('Maximum Days', 'Select maximum 7 training days');
//         return;
//       }
//       selectedDays.add(dayKey);
//     }
//   }

//   // Helper method to get full day names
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
// }

import 'package:get/get.dart';
import 'package:parag_s_application/core/utils/app_snackbar.dart';
import 'package:parag_s_application/service/hive_service.dart';
import '../../../core/app_export.dart';

class SettingsController extends GetxController {
  final selectedDays = <String>[].obs;
  final HiveService _hiveService = HiveService.instance;

  @override
  void onInit() {
    super.onInit();
    _loadSelectedDays();
  }

  void _loadSelectedDays() {
    selectedDays.value = _hiveService.getSelectedDays();
  }

  void toggleDay(String dayKey) {
    if (selectedDays.contains(dayKey)) {
      if (selectedDays.length <= 2) {
        showCustomSnackbar(
            "Select at least 2 training days", SnackbarType.error);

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
  }

  // Helper method to get full day names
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
}
