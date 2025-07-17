import '../../../core/app_export.dart';

class WorkoutController extends GetxController {
  RxInt selectedSetIndex = 0.obs;
  RxList<bool> completedSets = <bool>[false, false, false].obs;
  final int totalSets = 3;
  final int reps = 11;

  void selectSet(int index) {
    selectedSetIndex.value = index;
  }

  void markSetCompleted(int index) {
    if (index >= 0 && index < totalSets) {
      completedSets[index] = true;
    }
  }

  Future<void> completeSet(int index) async {
    if (index >= 0 && index < totalSets) {
      completedSets[index] = true;
      if (index == totalSets - 1) {
        selectedSetIndex.value = index;
      }
      update();
    }
  }

  bool isSelected(int index) => selectedSetIndex.value == index;
  bool isExpanded(int index) => selectedSetIndex.value == index;
  bool isCompleted(int index) => completedSets[index];

  bool get isWorkoutComplete =>
      completedSets.every((element) => element == true);
}
