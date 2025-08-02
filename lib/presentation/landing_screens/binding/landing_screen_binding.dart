import 'package:get/get.dart';
import 'package:parag_s_application/presentation/landing_screens/controller/landing_screen_controller.dart';

class LandingScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LandingScreenController>(() => LandingScreenController());
  }
}
