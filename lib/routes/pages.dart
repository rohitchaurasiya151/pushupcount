import 'package:get/get.dart';
import 'package:parag_s_application/presentation/bottom_navbar/binding/bottom_nav_binding.dart';
import 'package:parag_s_application/presentation/bottom_navbar/main_wrapper.dart';
import 'package:parag_s_application/presentation/landing_screens/binding/landing_screen_binding.dart';
import 'package:parag_s_application/presentation/landing_screens/complate_setup.dart';
import 'package:parag_s_application/presentation/landing_screens/current_pushup_screen.dart';
import 'package:parag_s_application/presentation/landing_screens/first_landing_screen.dart';
import 'package:parag_s_application/presentation/landing_screens/goal_screen.dart';
import 'package:parag_s_application/presentation/notification/binding/notification_binding.dart';
import 'package:parag_s_application/presentation/progress_screen/binding/progress_binding.dart';
import 'package:parag_s_application/presentation/progress_screen/progress_screen.dart';
import 'package:parag_s_application/presentation/setting/binding/setting_binding.dart';
import 'package:parag_s_application/presentation/setting/setting_screen.dart';
import 'package:parag_s_application/presentation/splash_screen/splash_screen.dart';
import 'package:parag_s_application/presentation/subscription/subscription_screen.dart';
import 'package:parag_s_application/presentation/workout_reminder/workout_reminder_screen.dart';
import 'package:parag_s_application/presentation/workout_screen/binding/workout.binding.dart';
import 'package:parag_s_application/presentation/workout_screen/workout_screen.dart';

part 'routes.dart';

class AppPages {
  static List<GetPage<dynamic>> routes = [
    GetPage(
      name: Routes.initial,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: Routes.firstlandingScreen,
      page: () => FirstLandingScreen(),
    ),
    GetPage(
      name: Routes.currentPushUpScreen,
      page: () => CurrentPushupScreen(),
      binding: LandingScreenBinding(),
    ),
    GetPage(
      name: Routes.goalScreen,
      page: () => GoalScreen(),
      binding: LandingScreenBinding(),
    ),
    GetPage(
      name: Routes.complateSetup,
      page: () => ComplateSetupScreen(),
      binding: LandingScreenBinding(),
    ),
    GetPage(
      name: Routes.mainWrapper,
      page: () => MainWrapper(),
      binding: BottomNavBinding(),
    ),
    GetPage(
      name: Routes.workoutScreen,
      page: () => WorkoutScreen(),
      binding: WorkoutBinding(),
    ),
    GetPage(
      name: Routes.progress,
      page: () => const ProgressScreen(),
      binding: ProgressBinding(),
    ),
    GetPage(
      name: Routes.settingScreen,
      page: () => SettingsScreen(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: Routes.workoutReminders,
      page: () => WorkoutReminderScreen(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: Routes.subscriptionScreen,
      page: () => const SubscriptionScreen(),
    ),
  ];
}
