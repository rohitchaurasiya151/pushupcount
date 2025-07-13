import 'package:get/get.dart';
import '../../../core/app_export.dart';

class PremiumSubscriptionController extends GetxController {
  void onClosePressed() {
    Get.back();
  }

  void onSubscriptionPressed() {
    // Handle subscription logic
    print('Subscription button pressed');
    // Add subscription functionality here
  }

  void onRestorePurchasePressed() {
    // Handle restore purchase logic
    print('Restore purchase pressed');
    // Add restore purchase functionality here
  }
}
