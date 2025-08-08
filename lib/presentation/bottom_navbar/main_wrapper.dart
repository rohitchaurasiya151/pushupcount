import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pushcount/core/utils/app_string.dart';
import 'package:pushcount/core/utils/image_constant.dart';
import 'package:pushcount/presentation/bottom_navbar/controller/bottom_nav_controller.dart';
import 'package:pushcount/presentation/bottom_navbar/custom_bottom_nav_bar.dart';
import 'package:pushcount/presentation/progress_screen/progress_screen.dart';
import 'package:pushcount/presentation/setting/setting_screen.dart';
import 'package:pushcount/presentation/workout_screen/workout_screen.dart';

class MainWrapper extends StatelessWidget {
  final List<Widget> pages = [
    WorkoutScreen(),
    ProgressScreen(),
    SettingsScreen(),
  ];

  final List<BottomNavItem> navItems = [
    BottomNavItem(
      label: AppStrings.navWorkout,
      selectedIconPath: ImageConstant.dumbleBlue,
      unselectedIconPath: ImageConstant.dumbleGrey,
    ),
    BottomNavItem(
      label: AppStrings.navProgress,
      selectedIconPath: ImageConstant.analysisBlue,
      unselectedIconPath: ImageConstant.analysisGrey,
    ),
    BottomNavItem(
      label: AppStrings.navSettings,
      selectedIconPath: ImageConstant.settingBlue,
      unselectedIconPath: ImageConstant.settingGrey,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BottomNavController>();

    return Obx(() => Scaffold(
          body: pages[controller.selectedIndex.value],
          bottomNavigationBar: CustomBottomNavBar(items: navItems),
        ));
  }
}
