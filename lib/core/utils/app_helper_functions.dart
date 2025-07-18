import 'package:flutter/cupertino.dart';
import 'package:parag_s_application/routes/pages.dart';
import 'package:parag_s_application/service/hive_service.dart';
import 'package:permission_handler/permission_handler.dart';

class AppHelperFunctions {
  Future<String> getInitialRoute() async {
    final isOnboardingComplete = HiveService.instance.isOnboardingCompleted();
    final hasPushupData = HiveService.instance.getCurrentPushup() > 0 &&
        HiveService.instance.getGoalPushup() > 0;
    if (isOnboardingComplete && hasPushupData) {
      return Routes.mainWrapper;
    }
    return Routes.initial;
  }

  Future<bool> requestNotificationPermission() async {
    try {
      final status = await Permission.notification.request();

      if (status.isGranted) {
        return true;
      } else if (status.isPermanentlyDenied) {
        await openAppSettings();
      }
      return false;
    } catch (e) {
      debugPrint('Notification permission error: $e');
      return false;
    }
  }

  Future<PermissionStatus> getNotificationPermissionStatus() async {
    return await Permission.notification.status;
  }
}
