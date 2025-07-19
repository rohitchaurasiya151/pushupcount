import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:parag_s_application/service/hive_service.dart';

class ProgressController extends GetxController {
  final startingMax = 0.obs;
  final goalMax = 0.obs;
  final currentMax = 0.obs;
  final weeksDone = 0.obs;

  Box? _box;

  double get progressPercent {
    final g = goalMax.value;
    if (g <= 0) return 0.0;
    return (currentMax.value / g).clamp(0.0, 1.0);
  }

  // String get progressLabel => "${(progressPercent * 100).round()}%";
  String get progressLabel => "${(progressPercent * 100).toStringAsFixed(0)}%";

  @override
  void onInit() {
    super.onInit();
    _loadFromHive();
    _attachHiveListener();
  }

  void reloadFromHive() => _loadFromHive();

  void _loadFromHive() {
    final hive = HiveService.instance;
    final start = hive.getCurrentPushup();
    final goal = hive.getGoalPushup();

    print('ProgressController: _loadFromHive() start=$start goal=$goal');

    startingMax.value = start;
    goalMax.value = goal;

    if (currentMax.value == 0 || currentMax.value < start) {
      currentMax.value = start;
    }
  }

  void _attachHiveListener() {
    _box = HiveService.instance.box;
    _box?.listenable().addListener(_loadFromHive);
  }

  @override
  void onClose() {
    _box?.listenable().removeListener(_loadFromHive);
    super.onClose();
  }

  void updateCurrentMax(int newMax) {
    currentMax.value = newMax;
  }

  void incrementWeek() => weeksDone.value++;
}
