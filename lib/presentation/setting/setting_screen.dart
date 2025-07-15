 
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/presentation/setting/controller/setting_controller.dart';
import 'package:parag_s_application/routes/pages.dart';
import 'package:parag_s_application/widgets/custom_dailog.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';

class SettingsScreen extends StatefulWidget {
  SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {


void _showResetProgress(BuildContext context) {
  CustomDialog.show(
    context: context,
    title: "Reset progress",
    subTitle: "Reset Your Progress?",
    semiSubTitle: "This will permanently erase all your current progress...",
    buttonOneText: "Yes, Reset Everything",  
    buttonTwoText: "Cancel",
    customButtonOne: CustomMainButton(
      onTap: () {
        Get.back();
       },
      text: "Yes, Reset Everything",
      buttonColor: Colors.red,  
      textColor: Colors.white, 
      forceTap: true, 
    ),
  );
} 
void _showContactSupport(BuildContext context) {
  CustomDialog.show(
    context: context,
    title: "Contact Support",
    subTitle: "Need Help? We’re Here for You.",
    semiSubTitle: "If you're facing any issues, feel free to contact us at:",
    buttonOneText: "support@example.com", 
    buttonTwoText: "Cancel",
    customButtonOne: CustomMainButton(
      onTap: () {
        Get.back();
       },
      text: "support@example.com",
      buttonColor: Colors.red,  
      textColor: Colors.white, 
      forceTap: true,  
    ),
  );
}
  final SettingsController controller = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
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
            color: const Color(0xFF1F2F67),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
            Container(
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
              decoration: BoxDecoration(
                color: Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(12.w),
              ),
              child: Column(
                children: [
                  _buildWeekDaysRow(),
                  SizedBox(height: 12.h),
                  Text(
                    "Choose 2-5 training Days",
                    style: TextStyle(
                      fontSize: 14.fSize,
                      color: controller.selectedDays.length >= 2 &&
                              controller.selectedDays.length <= 5
                          ? const Color(0xFF6B7280)
                          : const Color(0xFFEF4444),
                    ),
                  ),
                  SizedBox(
                    height: 12.h,
                  ),
                  Divider(
                    color: Color(0xff0000000).withOpacity(0.1),
                  ),
                  SettingsListTile(
                    text: "Set Reminder",
                    color: const Color(0xFF2563EB),
                    onTap: () {Get.toNamed(Routes.workoutReminders);},
                    centerText: true,
                    showDivider: false,
                    showChevron: true,
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            _buildSectionTitle("ACCOUNT"),
            SizedBox(height: 16.h),
            SettingsListTile(
              text: "Reset Progress",
              color: const Color(0xFFEF4444),
              onTap: () {
                _showResetProgress(
                  context,
                );
              },
            ),
            SettingsListTile(
              text: "Manage Subscription",
              color: const Color(0xFF2563EB),
              onTap: () {Get.toNamed(Routes.subscriptionScreen);},
            ),
            SettingsListTile(
              text: "Contact Support",
              color: const Color(0xFF2563EB),
              onTap: () {_showContactSupport(context);},
              showDivider: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14.fSize,
        color: const Color(0xFF667085),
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
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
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
              color: const Color(0xFF3B414D),
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 16.fSize,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF2C68EC),
                ),
              ),
              if (isButton) SizedBox(width: 4.w),
              if (isButton)
                Icon(
                  Icons.chevron_right,
                  color: const Color(0xFF2C68EC),
                  size: 20.w,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeekDaysRow() {
    final days = [
      {'key': 'Mon', 'label': 'M'},
      {'key': 'Tue', 'label': 'T'},
      {'key': 'Wed', 'label': 'W'},
      {'key': 'Thu', 'label': 'T'},
      {'key': 'Fri', 'label': 'F'},
      {'key': 'Sat', 'label': 'S'},
      {'key': 'Sun', 'label': 'S'},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: days
          .map((day) => _buildDayCircle(day['key']!, day['label']!))
          .toList(),
    );
  }

  Widget _buildDayCircle(String key, String label) {
    return GetX<SettingsController>(builder: (controller) {
      final isSelected = controller.selectedDays.contains(key);
      return GestureDetector(
        onTap: () => controller.toggleDay(key),
        child: Container(
          width: 32.w,
          height: 32.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isSelected ? const Color(0xFF3B82F6) : Colors.transparent,
            border: Border.all(
              color: isSelected ? Colors.transparent : const Color(0xFFE5E7EB),
              width: 1.5,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14.fSize,
                color: isSelected ? Colors.white : const Color(0xFF6B7280),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      );
    });
  }
}

class SettingsListTile extends StatelessWidget {
  final String text;
  final Color color;
  final VoidCallback? onTap;
  final bool centerText;
  final bool showChevron;
  final bool showDivider;

  const SettingsListTile({
    super.key,
    required this.text,
    required this.color,
    this.onTap,
    this.centerText = false,
    this.showChevron = false,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: 16.h,
          horizontal: centerText ? 0 : 16.w,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.w),
        ),
        child: Column(
          crossAxisAlignment:
              centerText ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: centerText
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  text,
                  style: TextStyle(
                    fontSize: 16.fSize,
                    color: color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (showChevron)
                  Icon(
                    Icons.chevron_right,
                    color: color,
                    size: 20.w,
                  ),
              ],
            ),
            if (showDivider) ...[
              SizedBox(height: 12.h),
              Divider(color: const Color(0xFFE5E7EB), thickness: 1),
            ],
          ],
        ),
      ),
    );
  }
}
