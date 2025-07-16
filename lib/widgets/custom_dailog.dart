import 'package:flutter/material.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';
import '../core/app_export.dart';

class CustomDialog extends StatelessWidget {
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
    VoidCallback? onButtonOneTap,
    VoidCallback? onButtonTwoTap,
    Widget? customButtonOne,
    Widget? customButtonTwo,
  }) {
    showDialog(
      context: context,
      builder: (_) => CustomDialog(
        title: title,
        subTitle: subTitle,
        semiSubTitle: semiSubTitle,
        buttonOneText: buttonOneText,
        buttonTwoText: buttonTwoText,
        onButtonOneTap: onButtonOneTap,
        onButtonTwoTap: onButtonTwoTap,
        customButtonOne: customButtonOne,
        customButtonTwo: customButtonTwo,
        isExtraText: isExtraText,
        btn1Color: btn1Color,
        btn1textColor: btn1textColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Color(0xFFF9FAFB),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF3B414D),
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Divider(
              color: Color(0XffE5E7EB),
              thickness: 1.5,
            ),
            SizedBox(height: 16.h),
            Text(
              subTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                color: const Color(0xff1F2F67),
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              semiSubTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF818DA6),
              ),
            ),
            SizedBox(height: 16.h),
            Column(
              children: [
                CustomMainButton(
                  btnBorderColor: Colors.transparent,
                  height: 57.h,
                  textSize: 15.sp,
                  onTap: () {
                    Get.back();
                    onButtonOneTap?.call();
                  },
                  isEnabled: false,
                  borderRadies: 12.r,
                  forceTap: true,
                  text: buttonOneText,
                  buttonColor: btn1Color,
                  textColor: btn1textColor,
                ),
                isExtraText == true
                    ? Padding(
                        padding: EdgeInsets.only(top: 8.h, bottom: 24.h),
                        child: Text(
                          "We’ll get back to you as soon as possible.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Color(0xff818DA6),
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp),
                        ),
                      )
                    : SizedBox(height: 8.h),
                CustomMainButton(
                  height: 57.h,
                  forceTap: true,
                  borderRadies: 12.r,
                  isEnabled: false,
                  textSize: 16.sp,
                  buttonColor: Colors.white,
                  textColor: const Color(0xFF667085),
                  onTap: () {
                    Get.back();
                    onButtonTwoTap?.call();
                  },
                  text: buttonTwoText,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
