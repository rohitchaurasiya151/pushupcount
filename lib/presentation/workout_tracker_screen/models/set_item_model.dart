import 'package:get/get.dart';
import '../../../core/app_export.dart';

/// This class is used in the [WorkoutTrackerScreen] screen with GetX for set items.

class SetItemModel {
  Rx<String>? setNumber;
  Rx<String>? reps;
  Rx<String>? setValue;

  SetItemModel({
    this.setNumber,
    this.reps,
    this.setValue,
  });
}
