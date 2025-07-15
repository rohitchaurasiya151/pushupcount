import 'package:get/get.dart';

// class WorkoutController extends GetxController {
//   RxInt selectedSetIndex = (-1).obs;
//   final int totalSets = 3;
//   final int reps = 11;

//   void selectSet(int index) {
//     selectedSetIndex.value = index;
//   }

//   bool isSelected(int index) => selectedSetIndex.value == index;
//   bool isExpanded(int index) => selectedSetIndex.value == index;
  
//   bool get isWorkoutComplete {
     
//     return selectedSetIndex.value == totalSets - 1;
//   }
// }

 class WorkoutController extends GetxController {
  RxInt selectedSetIndex = (-1).obs;
  RxList<bool> completedSets = <bool>[false, false, false].obs;
  final int totalSets = 3;
  final int reps = 11;

  void selectSet(int index) {
    selectedSetIndex.value = index;
    if (index > 0) {
      completedSets[index-1] = true; // Mark previous set as completed
    }
  }

  bool isSelected(int index) => selectedSetIndex.value == index;
  bool isExpanded(int index) => selectedSetIndex.value == index;
  bool isCompleted(int index) => completedSets[index];
  
  bool get isWorkoutComplete => selectedSetIndex.value == totalSets - 1;
}