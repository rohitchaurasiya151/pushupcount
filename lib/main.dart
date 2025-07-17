import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:parag_s_application/presentation/landing_screens/controller/landing_screen_controller.dart';
import 'package:parag_s_application/presentation/splash_screen/controller/splash_screen_controller.dart';
import 'package:parag_s_application/routes/pages.dart';
import 'package:parag_s_application/service/hive_service.dart';
import 'package:parag_s_application/service/notification_service.dart';
import 'core/app_export.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefUtils().init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Hive.initFlutter();
  await HiveService.instance.init();

  final notificationService = NotificationService();
  await notificationService.initialize();

  Get.put(LandingScreenController());
  await PrefUtils().init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  final initialRoutes = await _getInitialRoute();

  Get.put(LandingScreenController());
  Get.put(SplashScreenController());
  Get.put(notificationService);

  runApp(MyApp(initialRoute: initialRoutes));
}

Future<String> _getInitialRoute() async {
  // Check if onboarding is completed and valid pushup data exists
  final isOnboardingComplete = HiveService.instance.isOnboardingCompleted();
  final hasPushupData = HiveService.instance.getCurrentPushup() > 0 &&
      HiveService.instance.getGoalPushup() > 0;

  // If onboarding is complete and we have valid data, go to main wrapper
  if (isOnboardingComplete && hasPushupData) {
    return Routes.mainWrapper;
  }

  // Otherwise start with splash screen which will redirect appropriately
  return Routes.initial;
}

class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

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
          initialRoute: initialRoute,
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
