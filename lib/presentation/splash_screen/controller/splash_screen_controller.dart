import 'package:get/get.dart';
import 'package:pushcount/presentation/subscription/controller/subscription_controller.dart';
import 'package:pushcount/service/hive_service.dart';
import 'package:pushcount/routes/pages.dart';

class SplashScreenController extends GetxController {
  final isLoading = true.obs;

  final SubscriptionController subscriptionController =
      Get.put<SubscriptionController>(SubscriptionController());
  @override
  void onInit() {
    super.onInit();
    checkOnboardingStatus();
  }

  Future<void> checkOnboardingStatus() async {
    try {
      await Future.delayed(Duration(seconds: 3));

     await subscriptionController.restorePurchases();

      final isOnboardingComplete = HiveService.instance.isOnboardingCompleted();
      final isPurchase = HiveService.instance.hasAccess();
      final hasPushupData =
          HiveService.instance.getCurrentPushup() > 0 && HiveService.instance.getGoalPushup() > 0;

      if (isOnboardingComplete && hasPushupData) {
        if (isPurchase) {
          Get.offNamed(Routes.mainWrapper);
        } else {
          Get.offNamed(Routes.subscriptionScreen);
        }
      } else {
        Get.offNamed(Routes.firstLandingScreen);
      }
    } catch (e) {
      Get.offNamed(Routes.firstLandingScreen);
    } finally {
      isLoading(false);
    }
  }
}
