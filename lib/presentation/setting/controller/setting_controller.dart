import '../../../core/app_export.dart';

class SettingsController extends GetxController {
  final selectedDays = <String>['Mon', 'Wed', 'Fri'].obs;

  void toggleDay(String dayKey) {
    if (selectedDays.contains(dayKey)) {
      if (selectedDays.length <= 2) {
        Get.snackbar('Minimum Days', 'Select at least 2 training days');
        return;
      }
      selectedDays.remove(dayKey);
    } else {
      if (selectedDays.length >= 7) {
        Get.snackbar('Maximum Days', 'Select maximum 7 training days');
        return;
      }
      selectedDays.add(dayKey);
    }
  }
}
