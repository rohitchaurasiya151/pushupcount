import 'package:get/get.dart';
import 'package:pushcount/presentation/progress_screen/controller/progress_controller.dart';

class ProgressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProgressController>(() => ProgressController());
  }
}