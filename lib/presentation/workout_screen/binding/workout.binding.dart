import 'package:parag_s_application/presentation/workout_screen/controller/workout_controller.dart';

import '../../../core/app_export.dart';

class WorkoutBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WorkoutController>(() => WorkoutController());
  }
}
