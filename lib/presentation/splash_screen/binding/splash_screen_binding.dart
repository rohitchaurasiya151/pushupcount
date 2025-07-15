import 'package:get/get.dart';
import 'package:parag_s_application/presentation/splash_screen/controller/splash_screen_controller.dart';
 
class SplashScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashScreenController());
  }
}
