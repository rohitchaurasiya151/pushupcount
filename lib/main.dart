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
import 'package:timezone/data/latest.dart' as tz;
import 'core/app_export.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await HiveService.instance.init();

  final initialRoute = await AppHelperFunctions().getInitialRoute();
  tz.initializeTimeZones();

  await PrefUtils().init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  Get.put(LandingScreenController());
  Get.put(SplashScreenController());
  Get.put(SettingsController());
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
  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return GetMaterialApp(
          scrollBehavior: NoGlowScrollBehavior(),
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

// IOS Notifiaction Permission
// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   final notifService = NotificationServicesss();
//   await notifService.init();

//   // iOS only: ask user for permission (alerts, badge, sound).
//   await notifService.requestIOSPermissions();

//   // Optionally: auto-reschedule selected days after permission grant.
//   // await notifService.configureIOS(); // does request + refresh (if enabled)

//   runApp(MyApp());
// }

// /// Device Preview
// import 'package:device_preview/device_preview.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:parag_s_application/core/app_export.dart';
// import 'package:parag_s_application/core/utils/app_helper_functions.dart';
// import 'package:parag_s_application/presentation/landing_screens/controller/landing_screen_controller.dart';
// import 'package:parag_s_application/presentation/notification/controller/notification_controller.dart';
// import 'package:parag_s_application/presentation/setting/controller/setting_controller.dart';
// import 'package:parag_s_application/presentation/splash_screen/controller/splash_screen_controller.dart';
// import 'package:parag_s_application/routes/pages.dart';
// import 'package:parag_s_application/service/hive_service.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:timezone/data/latest.dart' as tz;

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Hive.initFlutter();
//   await HiveService.instance.init();

//   final initialRoute = await AppHelperFunctions().getInitialRoute();
//   tz.initializeTimeZones();

//   await requestNotificationPermission();

//   await PrefUtils().init();
//   await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

//   Get.put(LandingScreenController());
//   Get.put(SplashScreenController());
//   Get.put(SettingsController());
//   Get.put(NotificationController());
//   await PrefUtils().init();
//   await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

//   runApp(
//     DevicePreview(
//       enabled: true,
//       tools: const [
//         ...DevicePreview.defaultTools,
//       ],
//       builder: (context) => MyApp(initialRoute: initialRoute),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   final String initialRoute;

//   const MyApp({super.key, required this.initialRoute});

//   @override
//   Widget build(BuildContext context) {
//     return Sizer(
//       builder: (context, orientation, deviceType) {
//         return GetMaterialApp(
//           debugShowCheckedModeBanner: false,
//           useInheritedMediaQuery: true,
//           builder: DevicePreview.appBuilder,
//           theme: theme,
//           locale: const Locale('en', ''),
//           fallbackLocale: const Locale('en', ''),
//           title: 'Push-Up Pal',
//           initialRoute: initialRoute,
//           getPages: AppPages().pages,
//         );
//       },
//     );
//   }
// }
