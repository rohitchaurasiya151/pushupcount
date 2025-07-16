import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/core/utils/image_constant.dart';
import 'package:parag_s_application/presentation/bottom_navbar/controller/bottom_nav_controller.dart';
import 'package:parag_s_application/presentation/bottom_navbar/custom_bottom_nav_bar.dart';
import 'package:parag_s_application/presentation/progress_screen/progress_screen.dart';
import 'package:parag_s_application/presentation/setting/setting_screen.dart';
import 'package:parag_s_application/presentation/workout_screen/workout_screen.dart';

class MainWrapper extends StatelessWidget {
  MainWrapper({super.key}) {
    Get.put(BottomNavController());
  }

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
