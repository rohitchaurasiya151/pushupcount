import 'package:get/get.dart';
import '../controller/premium_subscription_controller.dart';
import '../../../core/app_export.dart';

class PremiumSubscriptionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PremiumSubscriptionController());
  }
}
