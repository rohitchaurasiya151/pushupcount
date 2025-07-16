import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import './controller/premium_subscription_controller.dart';

class PremiumSubscriptionScreen
    extends GetWidget<PremiumSubscriptionController> {
  const PremiumSubscriptionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorF9FAFB,
      body: SizedBox(
        height: 884.h,
        width: 430.h,
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: _buildMainContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: EdgeInsets.only(
        top: 30.h,
        right: 25.h,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          GestureDetector(
            onTap: () {
              controller.onClosePressed();
            },
            child: Container(
              width: 41.h,
              height: 41.h,
              decoration: BoxDecoration(
                color: appTheme.colorFFE4EC,
                borderRadius: BorderRadius.circular(11.h),
                border: Border.all(
                  color: appTheme.colorFFD9D9,
                  width: 1.h,
                ),
              ),
              child: Center(
                child: CustomImageView(
                  imagePath: ImageConstant.imgCancel01,
                  height: 15.h,
                  width: 15.h,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.h),
      child: Column(
        children: [
          SizedBox(height: 32.h),
          _buildHeadline(),
          SizedBox(height: 24.h),
          _buildSubtitle(),
          SizedBox(height: 48.h),
          _buildFeaturesTimeline(),
          SizedBox(height: 48.h),
          _buildSubscriptionButton(),
          SizedBox(height: 24.h),
          _buildTrialInfo(),
          SizedBox(height: 24.h),
          _buildRestorePurchase(),
          SizedBox(height: 32.h),
          _buildBottomIndicator(),
        ],
      ),
    );
  }

  Widget _buildHeadline() {
    return Container(
      constraints: BoxConstraints(maxWidth: 245.h),
      child: Text(
        'Go pro to keep Progressing!',
        style:
            TextStyleHelper.instance.headline34SemiBold.copyWith(height: 1.15),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildSubtitle() {
    return Container(
      constraints: BoxConstraints(maxWidth: 250.h),
      child: Text(
        'Unlock premium workouts, challenges,\nand progress insights.',
        style: TextStyleHelper.instance.body14Regular.copyWith(height: 1.36),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildFeaturesTimeline() {
    return Container(
      width: double.maxFinite,
      constraints: BoxConstraints(maxWidth: 306.h),
      child: Column(
        children: [
          _buildFeatureItem(
            iconPath: ImageConstant.img28Share,
            title: 'Personalized Plans',
            description:
                'Stay on track with custom routines built just for you.',
          ),
          SizedBox(height: 32.h),
          _buildFeatureItem(
            iconPath: ImageConstant.img28Bell,
            title: 'Workout Reminders',
            description: 'Never miss a session get gentle nudges to move.',
          ),
          SizedBox(height: 32.h),
          _buildFeatureItem(
            iconPath: ImageConstant.img,
            title: 'Progress Tracking',
            description:
                'See how far you\'ve come and where you\'re headed next.',
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem({
    required String iconPath,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 41.h,
          height: 41.h,
          decoration: BoxDecoration(
            color: appTheme.colorFF2563,
            borderRadius: BorderRadius.circular(20.h),
          ),
          child: Center(
            child: CustomImageView(
              imagePath: iconPath,
              height: 25.h,
              width: 25.h,
            ),
          ),
        ),
        SizedBox(width: 16.h),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyleHelper.instance.title20Medium
                    .copyWith(height: 1.2),
              ),
              SizedBox(height: 8.h),
              Text(
                description,
                style: TextStyleHelper.instance.body14Regular
                    .copyWith(height: 1.43),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSubscriptionButton() {
    return GestureDetector(
      onTap: () {
        controller.onSubscriptionPressed();
      },
      child: Container(
        width: 334.h,
        height: 91.h,
        decoration: BoxDecoration(
          color: appTheme.colorFF2563,
          borderRadius: BorderRadius.circular(12.h),
        ),
        child: Center(
          child: Text(
            '\$4.00/month\nStart Subscription',
            style:
                TextStyleHelper.instance.title20SemiBold.copyWith(height: 1.35),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _buildTrialInfo() {
    return Text(
      '7-day free trial starts automatically.',
      style: TextStyleHelper.instance.body14Regular.copyWith(height: 1.21),
    );
  }

  Widget _buildRestorePurchase() {
    return GestureDetector(
      onTap: () {
        controller.onRestorePurchasePressed();
      },
      child: Text(
        'Restore Purchase',
        style: TextStyleHelper.instance.title18Medium.copyWith(height: 1.22),
      ),
    );
  }

  Widget _buildBottomIndicator() {
    return Container(
      width: 136.h,
      height: 6.h,
      decoration: BoxDecoration(
        color: appTheme.blackCustom,
        borderRadius: BorderRadius.circular(3.h),
      ),
    );
  }
}
