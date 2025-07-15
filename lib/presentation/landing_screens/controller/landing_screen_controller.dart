import 'package:get/get.dart';

class LandingScreenController extends GetxController {
  var currentPushup = ''.obs;
  var goalPushup = ''.obs;

  String? validateCurrentPushup(String value) {
    if (value.isEmpty || int.tryParse(value) == null || int.parse(value) <= 0) {
      return 'Value Must Be Greater Than 0';
    }
    return null;
  }

  String? validateGoal(String value) {
    final current = int.tryParse(currentPushup.value) ?? 0;
    if (value.isEmpty || int.tryParse(value) == null || int.parse(value) <= current) {
      return 'Goal Must Be Greater Than Current Max';
    }
    return null;
  }
}
