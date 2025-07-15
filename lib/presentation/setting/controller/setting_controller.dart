import '../../../core/app_export.dart';

class SettingsController extends GetxController {
  final selectedDays = <String>['M', 'W', 'F'].obs; // Observable list

  void toggleDay(String day) {
    if (selectedDays.contains(day)) {
      if (selectedDays.length <= 2) {
        Get.snackbar('Warning', 'Select at least 2 days');
        return;
      }
      selectedDays.remove(day);
    } else {
      if (selectedDays.length >= 5) {
        Get.snackbar('Warning', 'Select maximum 5 days');
        return;
      }
      selectedDays.add(day);
    }
  }
}