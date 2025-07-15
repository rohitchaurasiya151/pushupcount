import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/routes/pages.dart';
 
 
class SplashScreenController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    print("SplashScreenController initialized");
    goNextFromSplash();
   }

  
 void goNextFromSplash() {
    Future.delayed(const Duration(milliseconds: 1000)).then((value) async {
        Get.toNamed(Routes.firstlandingScreen);
    });
  }
}
