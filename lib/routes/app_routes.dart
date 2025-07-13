import '../core/app_export.dart';
import 'package:get/get.dart';
import '../presentation/workout_tracker_screen/workout_tracker_screen.dart';
import '../presentation/premium_subscription_screen/premium_subscription_screen.dart';

import '../presentation/workout_tracker_screen/binding/workout_tracker_binding.dart';
import '../presentation/premium_subscription_screen/binding/premium_subscription_binding.dart';
import '../presentation/app_navigation_screen/app_navigation_screen.dart';
import '../presentation/app_navigation_screen/binding/app_navigation_binding.dart';

// ignore_for_file: must_be_immutable
class AppRoutes {
  static const String workoutTrackerScreen = '/workout_tracker_screen';
  static const String premiumSubscriptionScreen =
      '/premium_subscription_screen';

  static const String appNavigationScreen = '/app_navigation_screen';
  static const String initialRoute = '/initialRoute';

  static List<GetPage> pages = [
    GetPage(
      name: workoutTrackerScreen,
      page: () => WorkoutTrackerScreen(),
      bindings: [WorkoutTrackerBinding()],
    ),
    GetPage(
      name: premiumSubscriptionScreen,
      page: () => PremiumSubscriptionScreen(),
      bindings: [PremiumSubscriptionBinding()],
    ),
    GetPage(
      name: appNavigationScreen,
      page: () => AppNavigationScreen(),
      bindings: [AppNavigationBinding()],
    ),
    GetPage(
      name: initialRoute,
      page: () => AppNavigationScreen(),
      bindings: [AppNavigationBinding()],
    ),
  ];
}
