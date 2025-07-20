import 'package:parag_s_application/core/utils/app_snackbar.dart';

import '../models/workout_tracker_model.dart';
import '../models/set_item_model.dart';
import '../../../core/app_export.dart';

class WorkoutTrackerController extends GetxController {
  Rx<WorkoutTrackerModel?> workoutTrackerModel = Rx<WorkoutTrackerModel?>(null);
  RxList<SetItemModel> sets = <SetItemModel>[].obs;
  RxString selectedSet = ''.obs;

  @override
  void onInit() {
    super.onInit();
    initializeWorkoutData();
  }

  void initializeWorkoutData() {
    workoutTrackerModel.value = WorkoutTrackerModel(
      workoutInfo: 'WORKOUT 3 OF WEEK 2'.obs,
    );

    sets.value = [
      SetItemModel(
        setNumber: 'Set 2 :'.obs,
        reps: '11 Reps'.obs,
        setValue: 'set2'.obs,
      ),
      SetItemModel(
        setNumber: 'Set 3 :'.obs,
        reps: '11 Reps'.obs,
        setValue: 'set3'.obs,
      ),
    ];
  }

  void selectSet(String setValue) {
    selectedSet.value = setValue;
    print('Set $setValue completed');
  }

  void markWorkoutComplete() {
    AppSnackbar().showSuccess("Workout marked as complete! Great job!");
  }

  void navigateToWorkout() {
    print('Navigating to workout');
  }

  void navigateToProgress() {
    print('Navigating to progress');
  }

  void navigateToSettings() {
    print('Navigating to settings');
  }
}
