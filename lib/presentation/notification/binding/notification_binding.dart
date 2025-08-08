// notification_binding.dart
import 'package:get/get.dart';
import 'package:pushcount/presentation/notification/controller/notification_controller.dart';

class NotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotificationController());
  }
}
