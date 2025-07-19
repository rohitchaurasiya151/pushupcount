// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/core/utils/app_snackbar.dart';
import 'package:parag_s_application/core/utils/app_string.dart';
import 'package:parag_s_application/presentation/landing_screens/controller/landing_screen_controller.dart';
import 'package:parag_s_application/presentation/landing_screens/current_pushup_screen.dart';
import 'package:parag_s_application/presentation/landing_screens/goal_screen.dart';
import 'package:parag_s_application/presentation/setting/controller/setting_controller.dart';
import 'package:parag_s_application/presentation/setting/widget/settings_list_tile.dart';
import 'package:parag_s_application/routes/pages.dart';
import 'package:parag_s_application/widgets/custom_appBar.dart';
import 'package:parag_s_application/widgets/custom_dailog.dart';
import 'package:parag_s_application/widgets/custom_image_view.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';

class SettingsScreen extends StatefulWidget {
  SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  void showResetProgressDailog(BuildContext context) {
    CustomDialog.show(
      isExtraText: false,
      btn1textColor: appTheme.white,
      btn1Color: appTheme.colorD3160F,
      context: context,
      title: AppStrings.reset_progress,
      subTitle: AppStrings.reset_your_progress,
      semiSubTitle: AppStrings.this_will_permanently_erase,
      buttonOneText: AppStrings.yes_reset_everything,
      buttonTwoText: AppStrings.cancel,
      onPrimaryButtontap: () async {
        Get.back();
        // await Get.find<WorkoutController>().resetSelectedDaysToDefault();

        await _showResetProgressAndNavigate(context);
      },
      // customButtonOne: CustomMainButton(
      //   onTap: () async {
      //     // Get.back();
      //     await _showResetProgressAndNavigate(context);
      //   },
      //   text: AppStrings.yes_reset_everything,
      //   textColor: appTheme.white,
      //   forceTap: true,
      // ),
    );
  }

  Future<void> _showResetProgressAndNavigate(BuildContext context) async {
    // Show loading indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(
        child: CircularProgressIndicator(
          color: appTheme.blue600,
        ),
      ),
    );

    try {
      await controller.clearAllData();
      Get.offAllNamed(Routes.firstlandingScreen);
    } catch (e) {
      Get.back(); // Close loading indicator
      AppSnackbar().showError("Failed to reset progress: ${e.toString()}");
    }
  }

  void showContactSupportDailog(BuildContext context) {
    CustomDialog.show(
      isExtraText: true,
      btn1textColor: appTheme.blue600,
      btn1Color: appTheme.colorFFE4EC,
      context: context,
      title: AppStrings.contact_support,
      subTitle: AppStrings.need_help_we_are_here,
      semiSubTitle: AppStrings.if_you_are_facing_any_issues,
      buttonOneText: AppStrings.support_email,
      buttonTwoText: AppStrings.cancel,
      customButtonOne: CustomMainButton(
        onTap: () {
          Get.back();
        },
        text: AppStrings.support_email,
        textColor: appTheme.white,
        forceTap: true,
      ),
    );
  }

  final SettingsController controller = Get.put(SettingsController());
  final LandingScreenController landingScreencontroller =
      Get.find<LandingScreenController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      appBar: CustomAppBar(
        title: AppStrings.setting,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitles(AppStrings.CURRENT),
            SizedBox(height: 9.h),
            Obx(
              () => settingSectionItems(
                onTap: () async {
                  landingScreencontroller.isFromSettings.value = true;
                  final updated = await Get.to(
                    () => CurrentPushupScreen(),
                    arguments: {
                      'initialValue':
                          landingScreencontroller.currentPushup.value
                    },
                  );
                  if (updated == true) {
                    landingScreencontroller.loadInitialValues();
                  }
                  landingScreencontroller.isFromSettings.value = false;
                },
                // onTap: () async {
                //   landingScreencontroller.isFromSettings.value = true;
                //   final updated = await Get.toNamed(Routes.currentPushUpScreen);
                //   if (updated == true) {
                //     landingScreencontroller.loadInitialValues();
                //   }
                //   landingScreencontroller.isFromSettings.value = false;
                // },
                title: AppStrings.current_pushup_max,
                value:
                    "${landingScreencontroller.currentPushup.value} ${AppStrings.reps}",
                isButton: true,
              ),
            ),
            SizedBox(height: 24.h),
            sectionTitles(AppStrings.GOAL),
            SizedBox(height: 9.h),
            Obx(
              () => settingSectionItems(
                onTap: () async {
                  landingScreencontroller.isFromSettings.value = true;
                  final updated = await Get.to(
                    () => GoalScreen(),
                    arguments: {
                      'initialValue': landingScreencontroller.goalPushup.value
                    },
                  );
                  if (updated == true) {
                    landingScreencontroller.loadInitialValues();
                  }
                  landingScreencontroller.isFromSettings.value = false;
                },
                // onTap: () async {
                //   landingScreencontroller.isFromSettings.value = true;
                //   final updated = await Get.toNamed(Routes.goalScreen);
                //   if (updated == true) {
                //     landingScreencontroller.loadInitialValues();
                //   }
                //   landingScreencontroller.isFromSettings.value = false;
                // },
                title: AppStrings.current_goal,
                value:
                    "${landingScreencontroller.goalPushup.value} ${AppStrings.reps}",
                isButton: true,
              ),
            ),
            SizedBox(height: 24.h),
            sectionTitles(AppStrings.training_days),
            SizedBox(height: 12.h),
            DayCirclefullContainer(),
            SizedBox(height: 24.h),
            sectionTitles(AppStrings.setting),
            SizedBox(height: 11.h),
            Container(
              decoration: BoxDecoration(
                color: appTheme.white,
                borderRadius: BorderRadius.circular(10.r),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  settingListTile(
                    text: AppStrings.reset_progress,
                    textColor: appTheme.colorDC262D,
                    onTap: () => showResetProgressDailog(context),
                  ),
                  settingListTile(
                    text: AppStrings.manage_subscription,
                    textColor: appTheme.color2C68EC,
                    onTap: () => Get.toNamed(Routes.subscriptionScreen),
                  ),
                  settingListTile(
                    text: AppStrings.contact_support,
                    textColor: appTheme.color2C68EC,
                    onTap: () => showContactSupportDailog(context),
                    showDivider: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionTitles(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14,
        color: appTheme.gray500,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget settingSectionItems({
    required String title,
    required String value,
    void Function()? onTap,
    bool isButton = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 18.w),
        decoration: BoxDecoration(
          color: appTheme.white,
          borderRadius: BorderRadius.circular(12.w),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16.sp,
                color: appTheme.color3B414D,
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: appTheme.color2C68EC,
                  ),
                ),
                if (isButton)
                  Padding(
                    padding: EdgeInsets.only(left: 9.w),
                    child: CustomImageView(
                      imagePath: ImageConstant.rightArrow,
                      color: appTheme.color2C68EC,
                    ),
                  )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget DayCirclefullContainer() {
    return Container(
        padding:
            EdgeInsets.only(top: 26.h, left: 18.w, right: 18.w, bottom: 8.h),
        decoration: BoxDecoration(
          color: appTheme.white,
          borderRadius: BorderRadius.circular(13.w),
        ),
        child: Column(
          children: [
            generateWeekdayRow(),
            SizedBox(
              height: 18.h,
            ),
            Text(
              AppStrings.choose_2_5_training_days,
              style: TextStyle(
                fontSize: 14.sp,
                color: appTheme.gray500,
              ),
            ),
            SizedBox(
              height: 18.h,
            ),
            Divider(
              color: appTheme.gray200,
            ),
            SettingsListTile(
              text: AppStrings.set_reminder,
              color: appTheme.color2C68EC,
              onTap: () {
                Get.toNamed(Routes.workoutReminders);
              },
              centerText: true,
              showDivider: false,
              showChevron: true,
            ),
          ],
        ));
  }

  Widget generateWeekdayRow() {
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
          .map((day) => showSelectDayCircle(day['key']!, day['label']!))
          .toList(),
    );
  }

  Widget showSelectDayCircle(String key, String label) {
    return GetX<SettingsController>(builder: (controller) {
      final isSelected = controller.selectedDays.contains(key);
      return GestureDetector(
        onTap: () => controller.toggleDay(key),
        child: Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isSelected ? appTheme.color2C68EC : appTheme.colorFFE4EC,
            border: Border.all(
              color: isSelected ? Colors.transparent : appTheme.colorD2E1FF,
              width: 1.5,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: isSelected ? appTheme.white : appTheme.colorFF6670,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      );
    });
  }
}

Widget settingListTile({
  required String text,
  required Color textColor,
  required VoidCallback onTap,
  bool showDivider = true,
}) {
  return Column(
    children: [
      ListTile(
        title: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w400,
            fontSize: 16.sp,
          ),
        ),
        onTap: onTap,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 2.h),
      ),
      if (showDivider)
        Divider(
          height: 1,
        ),
    ],
  );
}

Widget appDivider() {
  return Divider(
    color: appTheme.gray200,
    height: 0,
    thickness: 1,
  );
}
