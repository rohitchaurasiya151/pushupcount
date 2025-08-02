import 'package:parag_s_application/presentation/bottom_navbar/controller/bottom_nav_controller.dart';
import '../../../core/app_export.dart';

class BottomNavBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomNavController>(() => BottomNavController());
  }
}
