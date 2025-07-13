import 'package:get/get.dart';
import '../controller/workout_tracker_controller.dart';
import '../../../core/app_export.dart';

class WorkoutTrackerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WorkoutTrackerController>(
      () => WorkoutTrackerController(),
    );
  }
}
