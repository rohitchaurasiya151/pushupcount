import 'package:get/get.dart';
import 'package:parag_s_application/presentation/progress_screen/controller/progress_controller.dart';

class ProgressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProgressController>(() => ProgressController());
  }
}