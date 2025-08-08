import 'package:get/get.dart';
import 'package:pushcount/presentation/landing_screens/controller/landing_screen_controller.dart';

class LandingScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LandingScreenController>(() => LandingScreenController());
  }
}
