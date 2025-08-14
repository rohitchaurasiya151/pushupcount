import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:pushcount/core/utils/app_string.dart';
import 'package:pushcount/widgets/custom_main_button.dart';
import '../core/app_export.dart';

class CustomDialog extends StatefulWidget {
  final String title;
  final String subTitle;
  final String semiSubTitle;
  final String buttonOneText;
  final String buttonTwoText;
  final VoidCallback? onButtonOneTap;
  final VoidCallback? onButtonTwoTap;
  final Widget? customButtonOne;
  final Widget? customButtonTwo;
  final Color btn1Color;
  final Color btn1textColor;
  final bool? isExtraText;
  final bool showConfetti;

  const CustomDialog({
    Key? key,
    required this.title,
    required this.subTitle,
    required this.semiSubTitle,
    required this.buttonOneText,
    required this.buttonTwoText,
    this.onButtonOneTap,
    this.onButtonTwoTap,
    this.customButtonOne,
    this.customButtonTwo,
    required this.btn1Color,
    required this.btn1textColor,
    this.isExtraText = false,
    this.showConfetti = false,
  }) : super(key: key);

  static void show({
    required BuildContext context,
    required String title,
    required String subTitle,
    required String semiSubTitle,
    required String buttonOneText,
    required String buttonTwoText,
    required Color btn1Color,
    required Color btn1textColor,
    required bool isExtraText,
    VoidCallback? onPrimaryButtontap,
    VoidCallback? onSecondaryButtonTap,
    Widget? customButtonOne,
    Widget? customButtonTwo,
    bool showConfetti = false,
  }) {
    showDialog(
      context: context,
      builder: (_) => CustomDialog(
        title: title,
        subTitle: subTitle,
        semiSubTitle: semiSubTitle,
        buttonOneText: buttonOneText,
        buttonTwoText: buttonTwoText,
        onButtonOneTap: onPrimaryButtontap,
        onButtonTwoTap: onSecondaryButtonTap,
        customButtonOne: customButtonOne,
        customButtonTwo: customButtonTwo,
        isExtraText: isExtraText,
        btn1Color: btn1Color,
        btn1textColor: btn1textColor,
        showConfetti: showConfetti,
      ),
    );
  }

  @override
  State<CustomDialog> createState() => _CustomDialogState();
}

class _CustomDialogState extends State<CustomDialog> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 2));
    if (widget.showConfetti) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _confettiController.play();
      });
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Dialog(
          backgroundColor: appTheme.gray50,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.sp),
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Padding(
            padding: EdgeInsets.all(17.sp),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    widget.title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: appTheme.color3B414D,
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                Divider(
                  color: appTheme.gray200,
                  thickness: 1,
                ),
                SizedBox(height: 16.h),
                Text(
                  widget.subTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    color: appTheme.color1F2F67,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  widget.semiSubTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w400,
                    color: appTheme.color818DA6,
                  ),
                ),
                SizedBox(height: 16.h),
                Column(
                  children: [
                    CustomMainButton(
                      btnBorderColor: Colors.transparent,
                      height: 50.h,
                      textSize: 15.sp,
                      onTap: () {
                        Get.back();
                        widget.onButtonOneTap?.call();
                      },
                      isEnabled: false,
                      borderRadies: 12.r,
                      forceTap: true,
                      text: widget.buttonOneText,
                      buttonColor: widget.btn1Color,
                      textColor: widget.btn1textColor,
                    ),
                    widget.isExtraText == true
                        ? Padding(
                            padding: EdgeInsets.only(top: 8.h, bottom: 24.h),
                            child: Text(
                              AppStrings.wellGetBackToYou,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: appTheme.color818DA6, fontSize: 14.sp),
                            ),
                          )
                        : SizedBox(height: 8.h),
                    CustomMainButton(
                      height: 50.h,
                      forceTap: true,
                      borderRadies: 12.r,
                      isEnabled: false,
                      textSize: 16.sp,
                      buttonColor: Colors.white,
                      textColor: appTheme.colorFF6670,
                      onTap: () {
                        Get.back();
                        widget.onButtonTwoTap?.call();
                      },
                      text: widget.buttonTwoText,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (widget.showConfetti)
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              numberOfParticles: 35,
              blastDirection: pi / 2,
              gravity: 1,
              emissionFrequency: 0.02,
              minimumSize: const Size(2, 2),
              maximumSize: const Size(15, 15),
              maxBlastForce: 16,
              minBlastForce: 15,
              colors: const [
                Color(0xFF4CAF50),
                Color(0xFF81C784),
                Color(0xFF2196F3),
                Color(0xFF64B5F6),
                Color(0xFFE91E63),
                Color(0xFFF06292),
                Color(0xFFFF9800),
                Color(0xFFFFB74D),
                Color(0xFF9C27B0),
                Color(0xFFBA68C8),
              ],
              createParticlePath: (size) {
                final random = Random();
                final choice = random.nextInt(4);
                switch (choice) {
                  case 0:
                    return drawCircle(size);
                  case 1:
                    return drawRibbon(size);
                  case 2:
                    return drawBandedRectangle(size);
                  default:
                    return drawStar(size);
                }
              },
            ),
          ),
      ],
    );
  }

  Path drawStar(Size size) {
    double degToRad(double deg) => deg * (pi / 180.0);

    const numberOfPoints = 5;
    final halfWidth = size.width / 2;
    final externalRadius = halfWidth;
    final internalRadius = halfWidth / 2.5;
    final degreesPerStep = degToRad(360 / numberOfPoints);
    final halfDegreesPerStep = degreesPerStep / 2;

    final path = Path();
    final fullAngle = degToRad(360);
    path.moveTo(size.width, halfWidth);

    for (double step = 0; step < fullAngle; step += degreesPerStep) {
      path.lineTo(halfWidth + externalRadius * cos(step),
          halfWidth + externalRadius * sin(step));
      path.lineTo(halfWidth + internalRadius * cos(step + halfDegreesPerStep),
          halfWidth + internalRadius * sin(step + halfDegreesPerStep));
    }
    path.close();
    return path;
  }

  Path drawCircle(Size size) {
    final path = Path();
    path.addOval(Rect.fromCircle(
      center: Offset(size.width / 2, size.height / 2),
      radius: size.width / 2,
    ));
    return path;
  }

  Path drawTriangle(Size size) {
    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  Path drawRibbon(Size size) {
    final path = Path();
    path.moveTo(0, size.height / 4);
    path.lineTo(size.width / 2, size.height / 4);
    path.lineTo(size.width / 2 + size.width / 4, size.height);
    path.lineTo(size.width / 2 - size.width / 4, size.height);
    path.close();
    return path;
  }

  Path drawBandedRectangle(Size size) {
    final path = Path();
    final bandCount = 25;
    final bandHeight = size.height / bandCount;

    path.addRect(Rect.fromLTWH(0, 0, size.width, size.height));

    for (int i = 1; i < bandCount; i++) {
      path.moveTo(0, i * bandHeight);
      path.lineTo(size.width, i * bandHeight);
    }

    return path;
  }
}
