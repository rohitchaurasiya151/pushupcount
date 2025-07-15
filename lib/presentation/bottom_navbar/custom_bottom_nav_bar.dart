// widgets/custom_bottom_nav_bar.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/presentation/bottom_navbar/controller/bottom_nav_controller.dart';
 
class CustomBottomNavBar extends StatelessWidget {
  final List<BottomNavItem> items;

  const CustomBottomNavBar({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BottomNavController>();

    return Obx(() {
      return Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            final item = items[index];
            bool isSelected = controller.selectedIndex.value == index;

            return GestureDetector(
              onTap: () => controller.changeTab(index),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    isSelected ? item.selectedIconPath : item.unselectedIconPath,
                    height: 30.h,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.label,
                    style: TextStyle(
                      color: isSelected ? appTheme.colorFF2563 : Colors.grey,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            );
          }),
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