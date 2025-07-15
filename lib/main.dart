import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:parag_s_application/routes/pages.dart';
  import 'core/app_export.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefUtils().init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: theme,
          locale: const Locale('en', ''),
          fallbackLocale: const Locale('en', ''),
          title: 'parag_s_application',
          initialRoute: Routes.initial,
          getPages: AppPages().pages,
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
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
//  import 'package:parag_s_application/core/app_export.dart';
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
//        ],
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
//           // locale: DevicePreview.locale(context),
//           builder: DevicePreview.appBuilder,
//           debugShowCheckedModeBanner: false,
//           theme: theme,
//                 locale: const Locale('en', ''),
 
//           fallbackLocale: const Locale('en', ''),
//           title: 'parag_s_application',
//           initialRoute: Routes.initial,
//           getPages: AppPages().pages,
//         );
//       },
//     );
//   }
// }
