import 'package:get/get.dart';
import '../../../core/app_export.dart';

/// This class is used in the [WorkoutTrackerScreen] screen with GetX.

class WorkoutTrackerModel {
  Rx<String>? workoutInfo;

  WorkoutTrackerModel({
    this.workoutInfo,
  });
}
