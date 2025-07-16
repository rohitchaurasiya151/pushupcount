import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/custom_radio_button.dart';
import './controller/workout_tracker_controller.dart';
import './models/set_item_model.dart';

class WorkoutTrackerScreen extends GetWidget<WorkoutTrackerController> {
  WorkoutTrackerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      appBar: _buildAppBar(),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: appTheme.whiteCustom,
      elevation: 0,
      automaticallyImplyLeading: false,
      toolbarHeight: 89.h,
      title: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.h),
        child: Text(
          "Today's Workout",
          style: TextStyleHelper.instance.headline24SemiBold
              .copyWith(height: 1.17),
        ),
      ),
      centerTitle: false,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1.h),
        child: Container(
          height: 1.h,
          color: appTheme.colorFFE5E7,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWorkoutInfo(),
          SizedBox(height: 16.h),
          _buildExerciseCard(),
          SizedBox(height: 16.h),
          _buildSetsList(),
          SizedBox(height: 16.h),
          _buildCompleteButton(),
          SizedBox(height: 16.h),
          _buildRestInstructions(),
        ],
      ),
    );
  }

  Widget _buildWorkoutInfo() {
    return Obx(() => Text(
          controller.workoutTrackerModel.value?.workoutInfo?.value ?? '',
          style: TextStyleHelper.instance.body14Medium
              .copyWith(letterSpacing: 0.5),
        ));
  }

  Widget _buildExerciseCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(0.31, -0.95),
          end: Alignment(-0.31, 0.95),
          colors: [
            Color(0x2D759CFF),
            appTheme.color2DA7D2,
          ],
        ),
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Column(
        children: [
          _buildSet1Header(),
          SizedBox(height: 16.h),
          _buildExerciseIllustration(),
        ],
      ),
    );
  }

  Widget _buildSet1Header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              'Set 1 :',
              style: TextStyleHelper.instance.title16Medium,
            ),
            SizedBox(width: 8.h),
            Text(
              '11 Reps',
              style: TextStyleHelper.instance.title16,
            ),
          ],
        ),
        Container(
          height: 24.h,
          width: 24.h,
          decoration: BoxDecoration(
            border: Border.all(
              color: appTheme.colorFF2563,
              width: 2.h,
            ),
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }

  Widget _buildExerciseIllustration() {
    return Center(
      child: CustomImageView(
        imagePath: ImageConstant.imgGroup,
        height: 128.h,
        width: 256.h,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildSetsList() {
    return Obx(() => Column(
          children: List.generate(
            controller.sets.length,
            (index) => Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: _buildSetItem(controller.sets[index]),
            ),
          ),
        ));
  }

  Widget _buildSetItem(SetItemModel setItem) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                setItem.setNumber?.value ?? '',
                style: TextStyleHelper.instance.title16Medium,
              ),
              SizedBox(width: 8.h),
              Text(
                setItem.reps?.value ?? '',
                style: TextStyleHelper.instance.title16,
              ),
            ],
          ),
          Obx(() => CustomRadioButton<String>(
                value: setItem.setValue?.value ?? '',
                groupValue: controller.selectedSet.value,
                onChanged: (value) {
                  controller.selectSet(value ?? '');
                },
                activeColor: appTheme.colorFF2563,
                fillColor: appTheme.colorFFD1D5,
                size: 24.h,
              )),
        ],
      ),
    );
  }

  Widget _buildCompleteButton() {
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: ElevatedButton(
        onPressed: () {
          controller.markWorkoutComplete();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: appTheme.colorFF2563,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.h),
          ),
          elevation: 0,
        ),
        child: Text(
          'Mark Workout Complete',
          style: TextStyleHelper.instance.title18Medium
              .copyWith(color: appTheme.whiteCustom),
        ),
      ),
    );
  }

  Widget _buildRestInstructions() {
    return Center(
      child: Text(
        'Rest 1-2 mins between sets.',
        style: TextStyleHelper.instance.title16Medium
            .copyWith(color: appTheme.colorFF6B72),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      height: 112.h,
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        border: Border(
          top: BorderSide(
            color: appTheme.colorFFE5E7,
            width: 1.h,
          ),
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildNavItem(
                    ImageConstant.imgFrame,
                    'Workout',
                    true,
                    () => controller.navigateToWorkout(),
                  ),
                  _buildNavItem(
                    ImageConstant.imgFrameBlueGray500,
                    'Progress',
                    false,
                    () => controller.navigateToProgress(),
                  ),
                  _buildNavItem(
                    ImageConstant.imgIconlyLightSetting,
                    'Settings',
                    false,
                    () => controller.navigateToSettings(),
                  ),
                ],
              ),
            ),
          ),
          Container(
            height: 6.h,
            width: 136.h,
            margin: EdgeInsets.only(bottom: 4.h),
            decoration: BoxDecoration(
              color: appTheme.blackCustom,
              borderRadius: BorderRadius.circular(3.h),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
      String iconPath, String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomImageView(
            imagePath: iconPath,
            height: 32.h,
            width: 32.h,
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyleHelper.instance.body12.copyWith(
                color: isActive ? Color(0xFF2563EB) : appTheme.colorFF6B72),
          ),
        ],
      ),
    );
  }
}
