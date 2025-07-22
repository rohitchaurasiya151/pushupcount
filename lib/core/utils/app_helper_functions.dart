import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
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

  Future<PermissionStatus> getNotificationPermissionStatus() async {
    return await Permission.notification.status;
  }

  Future<bool> requestNotificationPermission() async {
    try {
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        final status = await Permission.notification.request();

        if (status.isGranted) {
          return true;
        } else if (status.isPermanentlyDenied) {
          await openAppSettings();
        }

        return false;
      }

      if (defaultTargetPlatform == TargetPlatform.android) {
        final androidInfo = await Permission.notification.status;

        if (androidInfo.isGranted) {
          return true;
        } else if (androidInfo.isDenied) {
          final requestStatus = await Permission.notification.request();
          if (requestStatus.isGranted) {
            return true;
          } else if (requestStatus.isPermanentlyDenied) {
            await openAppSettings();
          }
          return false;
        } else if (androidInfo.isPermanentlyDenied) {
          await openAppSettings();
          return false;
        }
      }

      return true; // Assume allowed on web or platforms that don't require permission
    } catch (e) {
      debugPrint('Notification permission error: $e');
      return false;
    }
  }
}

class NoGlowScrollBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child; // No glow effect
  }
}
