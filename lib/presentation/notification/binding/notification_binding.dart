// notification_binding.dart
import 'package:get/get.dart';
import 'package:parag_s_application/presentation/notification/controller/notification_controller.dart';

class NotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotificationController());
  }
}
