import 'package:get/get.dart';
import 'package:parag_s_application/presentation/bottom_navbar/binding/bottom_nav_binding.dart';
import 'package:parag_s_application/presentation/bottom_navbar/main_wrapper.dart';
import 'package:parag_s_application/presentation/landing_screens/complate_setup.dart';
import 'package:parag_s_application/presentation/landing_screens/current_pushup_screen.dart';
import 'package:parag_s_application/presentation/landing_screens/first_landing_screen.dart';
import 'package:parag_s_application/presentation/landing_screens/goal_screen.dart';
import 'package:parag_s_application/presentation/progress_screen/binding/progress_binding.dart';
import 'package:parag_s_application/presentation/progress_screen/progress_screen.dart';
import 'package:parag_s_application/presentation/setting/setting_screen.dart';
import 'package:parag_s_application/presentation/splash_screen/splash_screen.dart';
import 'package:parag_s_application/presentation/subscription/subscription_screen.dart';
import 'package:parag_s_application/presentation/workout_reminder/workout_reminder_screen.dart';
import 'package:parag_s_application/presentation/workout_screen/workout_screen.dart';

part 'routes.dart';

class AppPages {
  final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage<dynamic>(name: Routes.initial, page: () => SplashScreen()),
    GetPage<dynamic>(
        name: Routes.firstlandingScreen, page: () => FirstLandingScreen()),
    GetPage<dynamic>(
        name: Routes.currentPushUpScreen, page: () => CurrentPushupScreen()),
    GetPage<dynamic>(name: Routes.goalScreen, page: () => GoalScreen()),
    GetPage<dynamic>(
        name: Routes.complateSetup, page: () => ComplateSetupScreen()),
    GetPage<dynamic>(
        name: Routes.mainWrapper,
        page: () => MainWrapper(),
        binding: BottomNavBinding()),
    GetPage<dynamic>(
      name: Routes.workoutScreen,
      page: () => WorkoutScreen(),
    ),
    GetPage(
      name: '/progress',
      page: () => ProgressScreen(),
      binding: ProgressBinding(),
    ),
    GetPage<dynamic>(
      name: Routes.settingScreen,
      page: () => SettingsScreen(),
    ),
    GetPage<dynamic>(
      name: Routes.workoutReminders,
      page: () => WorkoutReminderScreen(),
    ),
    GetPage<dynamic>(
      name: Routes.subscriptionScreen,
      page: () => SubscriptionScreen(),
    ),
  ];
}
