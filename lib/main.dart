import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:parag_s_application/core/utils/app_helper_functions.dart';
import 'package:parag_s_application/presentation/landing_screens/controller/landing_screen_controller.dart';
import 'package:parag_s_application/presentation/notification/controller/notification_controller.dart';
import 'package:parag_s_application/presentation/setting/controller/setting_controller.dart';
import 'package:parag_s_application/presentation/splash_screen/controller/splash_screen_controller.dart';
import 'package:parag_s_application/routes/pages.dart';
import 'package:parag_s_application/service/hive_service.dart';
import 'package:parag_s_application/service/notification_service.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'core/app_export.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await HiveService.instance.init();

  final notificationService = NotificationService();
  // await notificationService.initialize();

  final initialRoute = await AppHelperFunctions().getInitialRoute();
  tz.initializeTimeZones();

  // await AppHelperFunctions().requestNotificationPermission();
  await requestNotificationPermission();
  // await AppHelperFunctions().getNotificationPermissionStatus();
  await PrefUtils().init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  Get.put(LandingScreenController());
  Get.put(SplashScreenController());
  Get.put(SettingsController());
  Get.put(notificationService);
  Get.put(NotificationController());

  runApp(MyApp(initialRoute: initialRoute));
}

class MyApp extends StatefulWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final NotificationController notificationController =
      Get.put(NotificationController());
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(
      LifecycleEventHandler(
        resumeCallBack: () async {
          // Reschedule notifications when app resumes in case timezone changed
          if (notificationController.notificationEnabled) {}
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: theme,
          locale: const Locale('en', ''),
          fallbackLocale: const Locale('en', ''),
          title: 'Push-Up Pal',
          initialRoute: widget.initialRoute,
          getPages: AppPages().pages,
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(1.0)),
              child: child!,
            );
          },
        );
      },
    );
  }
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

class LifecycleEventHandler extends WidgetsBindingObserver {
  final AsyncCallback? resumeCallBack;

  LifecycleEventHandler({
    this.resumeCallBack,
  });

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    switch (state) {
      case AppLifecycleState.resumed:
        if (resumeCallBack != null) {
          await resumeCallBack!();
        }
        break;
      default:
        break;
    }
  }
}
// import 'package:device_preview/device_preview.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:parag_s_application/core/app_export.dart';
// import 'package:parag_s_application/routes/pages.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await PrefUtils().init();
//   await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

//   runApp(
//     DevicePreview(
//       enabled: true,
//       tools: const [
//         ...DevicePreview.defaultTools,
//       ],
//       builder: (context) => const MyApp(),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Sizer(
//       builder: (context, orientation, deviceType) {
//         return GetMaterialApp(
//           useInheritedMediaQuery: true,
//           builder: DevicePreview.appBuilder,
//           debugShowCheckedModeBanner: false,
//           theme: theme,
//           locale: const Locale('en', ''),
//           fallbackLocale: const Locale('en', ''),
//           title: 'Push-Up Pal',
//           initialRoute: Routes.initial,
//           getPages: AppPages().pages,
//         );
//       },
//     );
//   }
// }
