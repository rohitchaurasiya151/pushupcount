import 'package:flutter/material.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/presentation/bottom_navbar/controller/bottom_nav_controller.dart';
import 'package:parag_s_application/widgets/custom_image_view.dart';

class CustomBottomNavBar extends StatelessWidget {
  final List<BottomNavItem> items;

  const CustomBottomNavBar({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BottomNavController>();

    return Obx(() {
      return BottomNavigationBar(
        currentIndex: controller.selectedIndex.value,
        onTap: controller.changeTab,
        type: BottomNavigationBarType.fixed,
        backgroundColor: appTheme.white,
        selectedItemColor: appTheme.blue600,
        unselectedItemColor: appTheme.gray500,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
        items: items.map((item) {
          return BottomNavigationBarItem(
            icon: Padding(
              padding: EdgeInsets.only(top: 8.h),
              child: CustomImageView(
                imagePath: item.unselectedIconPath,
                height: 24.h,
              ),
            ),
            activeIcon: Padding(
              padding: EdgeInsets.only(top: 8.h),
              child: CustomImageView(
                imagePath: item.selectedIconPath,
                height: 24.h,
              ),
            ),
            label: item.label,
          );
        }).toList(),
      );
    });
  }
}

class BottomNavItem {
  final String label;
  final String selectedIconPath;
  final String unselectedIconPath;

  BottomNavItem({
    required this.label,
    required this.selectedIconPath,
    required this.unselectedIconPath,
  });
}
