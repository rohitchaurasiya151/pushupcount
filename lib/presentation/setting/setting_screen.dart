// import 'package:flutter/material.dart';
// import 'package:parag_s_application/core/app_export.dart';
// import 'package:parag_s_application/presentation/setting/controller/setting_controller.dart';

// class SettingsScreen extends StatelessWidget {
//      SettingsScreen({super.key});
//   final SettingsController controller = Get.put(SettingsController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF9FAFB),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 1,
//         centerTitle: false,
//         title: Text(
//           "Settings",
//           style: TextStyle(
//             fontSize: 24.fSize,
//             color: Color(0xFF1F2F67),
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             // CURRENT SECTION
//             _buildSectionTitle("CURRENT"),
//             SizedBox(height: 8.h),
//             _buildSettingItem(
//               title: "Current Pushup Max",
//               value: "15 Reps",
//               isButton: true,
//             ),
//             SizedBox(height: 24.h),
            
//             // GOAL SECTION
//             _buildSectionTitle("GOAL"),
//             SizedBox(height: 8.h),
//             _buildSettingItem(
//               title: "Current Goal",
//               value: "30 Reps",
//               isButton: true,
//             ),
//             SizedBox(height: 24.h),
            
//               // TRAINING DAYS SECTION
//             _buildSectionTitle("TRAINING DAYS"),
//             SizedBox(height: 8.h),
//             _buildWeekDaysRow(controller),
//             SizedBox(height: 8.h),
//             Obx(() => Text(
//               "Selected ${controller.selectedDays.length} days",
//               style: TextStyle(
//                 fontSize: 14.fSize,
//                 color: controller.selectedDays.length >= 2 && 
//                       controller.selectedDays.length <= 5
//                     ? Color(0xFF6B7280)
//                     : Color(0xFFEF4444),
//               ),
//             )),
//             SizedBox(height: 16.h),
//             _buildTextButton("Set Reminder >", Color(0xFF2563EB)),
            
//             SizedBox(height: 24.h),
            
//             // ACCOUNT SECTION
//             _buildSectionTitle("ACCOUNT"),
//             SizedBox(height: 8.h),
//             _buildTextButton("Reset Progress", Color(0xFFEF4444)),
//             SizedBox(height: 16.h),
//             _buildTextButton("Manage Subscription", Color(0xFF2563EB)),
//             SizedBox(height: 16.h),
//             _buildTextButton("Contact Support", Color(0xFF2563EB)),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSectionTitle(String title) {
//     return Text(
//       title,
//       style: TextStyle(
//         fontSize: 14.fSize,
//         color: Color(0xFF6B7280),
//         fontWeight: FontWeight.w500,
//       ),
//     );
//   }

//   Widget _buildSettingItem({
//     required String title,
//     required String value,
//     bool isButton = false,
//   }) {
//     return Container(
//       padding: EdgeInsets.symmetric(vertical: 16.h, ),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12.w),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: 16.fSize,
//               color: Color(0xFF1F2F67),
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           Row(
//             children: [
//               Text(
//                 value,
//                 style: TextStyle(
//                   fontSize: 16.fSize,
//                   color: Color(0xFF6B7280),
//                 ),
//               ),
//               if (isButton) SizedBox(width: 4.w),
//               if (isButton) Icon(
//                 Icons.chevron_right,
//                 color: Color(0xFF9CA3AF),
//                 size: 20.w,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//  Widget _buildWeekDaysRow(SettingsController controller) {
//     final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
//     return Obx(() => Container(
//       padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12.w),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: days.map((day) => _buildDayCircle(day, controller)).toList(),
//       ),
//     ));
//   }

//   Widget _buildDayCircle(String day, SettingsController controller) {
//     return GestureDetector(
//       onTap: () => controller.toggleDay(day),
//       child: Obx(() {
//         final isSelected = controller.selectedDays.contains(day);
//         return Container(
//           width: 32.w,
//           height: 32.w,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: isSelected ? Color(0xFF3B82F6) : Colors.transparent,
//             border: Border.all(
//               color: isSelected ? Colors.transparent : Color(0xFFE5E7EB),
//               width: 1.5,
//             ),
//           ),
//           child: Center(
//             child: Text(
//               day,
//               style: TextStyle(
//                 fontSize: 14.fSize,
//                 color: isSelected ? Colors.white : Color(0xFF6B7280),
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//         );
//       }),
//     );
//   }
//   Widget _buildTextButton(String text, Color color) {
//     return GestureDetector(
//       onTap: () {
//         // Handle button tap
//       },
//       child: Container(
//         padding: EdgeInsets.symmetric(vertical: 16.h),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12.w),
//         ),
//         child: Center(
//           child: Text(
//             text,
//             style: TextStyle(
//               fontSize: 16.fSize,
//               color: color,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/presentation/setting/controller/setting_controller.dart';

class SettingsScreen extends StatelessWidget {
  SettingsScreen({super.key});
  final SettingsController controller = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
     return GetX<SettingsController>(
      builder: (_) {
        return Scaffold(
          backgroundColor: const Color(0xFFF9FAFB),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 1,
            centerTitle: false,
            title: Text(
              "Settings",
              style: TextStyle(
                fontSize: 24.fSize,
                color: Color(0xFF1F2F67),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildSectionTitle("CURRENT"),
                SizedBox(height: 8.h),
                _buildSettingItem(
                  title: "Current Pushup Max",
                  value: "15 Reps",
                  isButton: true,
                ),
                SizedBox(height: 24.h),

                _buildSectionTitle("GOAL"),
                SizedBox(height: 8.h),
                _buildSettingItem(
                  title: "Current Goal",
                  value: "30 Reps",
                  isButton: true,
                ),
                SizedBox(height: 24.h),

                _buildSectionTitle("TRAINING DAYS"),
                SizedBox(height: 8.h),
                _buildWeekDaysRow(controller),
                SizedBox(height: 8.h),

                // No Obx here anymore
                Text(
                  "Selected ${controller.selectedDays.length} days",
                  style: TextStyle(
                    fontSize: 14.fSize,
                    color: controller.selectedDays.length >= 2 &&
                            controller.selectedDays.length <= 5
                        ? Color(0xFF6B7280)
                        : Color(0xFFEF4444),
                  ),
                ),
                SizedBox(height: 16.h),
                _buildTextButton("Set Reminder >", Color(0xFF2563EB)),

                SizedBox(height: 24.h),
                _buildSectionTitle("ACCOUNT"),
                SizedBox(height: 8.h),
                _buildTextButton("Reset Progress", Color(0xFFEF4444)),
                SizedBox(height: 16.h),
                _buildTextButton("Manage Subscription", Color(0xFF2563EB)),
                SizedBox(height: 16.h),
                _buildTextButton("Contact Support", Color(0xFF2563EB)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14.fSize,
        color: Color(0xFF6B7280),
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildSettingItem({
    required String title,
    required String value,
    bool isButton = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.w),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16.fSize,
              color: Color(0xFF1F2F67),
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 16.fSize,
                  color: Color(0xFF6B7280),
                ),
              ),
              if (isButton) SizedBox(width: 4.w),
              if (isButton)
                Icon(
                  Icons.chevron_right,
                  color: Color(0xFF9CA3AF),
                  size: 20.w,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeekDaysRow(SettingsController controller) {
  final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  return Container(
    padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12.w),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children:
          days.map((day) => _buildDayCircle(day, controller)).toList(),
    ),
  );
}


  Widget _buildDayCircle(String day, SettingsController controller) {
    return GestureDetector(
      onTap: () => controller.toggleDay(day),
      child: Obx(() {
        final isSelected = controller.selectedDays.contains(day);
        return Container(
          width: 32.w,
          height: 32.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isSelected ? Color(0xFF3B82F6) : Colors.transparent,
            border: Border.all(
              color: isSelected ? Colors.transparent : Color(0xFFE5E7EB),
              width: 1.5,
            ),
          ),
          child: Center(
            child: Text(
              day,
              style: TextStyle(
                fontSize: 14.fSize,
                color: isSelected ? Colors.white : Color(0xFF6B7280),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildTextButton(String text, Color color) {
    return GestureDetector(
      onTap: () {
        // Handle button tap
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.w),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 16.fSize,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
