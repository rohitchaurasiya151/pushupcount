import 'package:get/get.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/core/utils/app_snackbar.dart';

class LandingScreenController extends GetxController {
  var currentPushup = ''.obs;
  var goalPushup = ''.obs;

  String? validateCurrentPushup(String value) {
    if (value.isEmpty || int.tryParse(value) == null || int.parse(value) <= 0) {
      showCustomSnackbar("Value must be greater than 0", SnackbarType.error);
      return 'Value must be greater than 0';
    }
    return null;
  }

  String? validateGoal(String value) {
    final current = int.tryParse(currentPushup.value) ?? 0;
    if (value.isEmpty ||
        int.tryParse(value) == null ||
        int.parse(value) <= current) {
      showCustomSnackbar(
          "Goal must be greater than current max", SnackbarType.error);

      return 'Goal must be greater than current max';
    }
    return null;
  }
}
