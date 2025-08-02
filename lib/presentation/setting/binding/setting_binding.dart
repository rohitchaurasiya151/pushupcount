import 'package:parag_s_application/presentation/setting/controller/setting_controller.dart';
import '../../../core/app_export.dart';

class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingsController>(() => SettingsController());
  }
}
