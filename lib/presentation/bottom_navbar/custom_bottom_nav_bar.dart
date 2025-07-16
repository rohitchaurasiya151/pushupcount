import 'package:flutter/material.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/presentation/bottom_navbar/controller/bottom_nav_controller.dart';

class CustomBottomNavBar extends StatelessWidget {
  final List<BottomNavItem> items;

  const CustomBottomNavBar({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BottomNavController>();

    return Obx(() {
      return SizedBox(
        height: 65.h,
        child: BottomNavigationBar(
          currentIndex: controller.selectedIndex.value,
          onTap: controller.changeTab,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xff2563EB),
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
          items: items.map((item) {
            return BottomNavigationBarItem(
              icon: Image.asset(
                item.unselectedIconPath,
                height: 24.h,
              ),
              activeIcon: Image.asset(
                item.selectedIconPath,
                height: 24.h,
              ),
              label: item.label,
            );
          }).toList(),
        ),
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
