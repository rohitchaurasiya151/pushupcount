import 'package:get/get.dart';
import 'package:parag_s_application/service/hive_service.dart';
import 'package:parag_s_application/routes/pages.dart';

class SplashScreenController extends GetxController {
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    checkOnboardingStatus();
  }

  Future<void> checkOnboardingStatus() async {
    try {
      await Future.delayed(Duration(seconds: 3));

      final isOnboardingComplete = HiveService.instance.isOnboardingCompleted();
      final hasPushupData = HiveService.instance.getCurrentPushup() > 0 &&
          HiveService.instance.getGoalPushup() > 0;

      if (isOnboardingComplete && hasPushupData) {
        Get.offNamed(Routes.mainWrapper);
      } else {
        Get.offNamed(Routes.firstlandingScreen);
      }
    } catch (e) {
      // Handle error (maybe retry or go to error screen)
      Get.offNamed(Routes.firstlandingScreen);
    } finally {
      isLoading(false);
    }
  }
}
