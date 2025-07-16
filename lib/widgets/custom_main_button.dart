// ignore_for_file: public_member_api_docs, sort_constructors_first, deprecated_member_use
import 'package:flutter/material.dart';

import '../core/app_export.dart';

class CustomMainButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final double? height;
  final double? width;
  final bool isEnabled;
  final bool forceTap;
  final bool showTrailingArrows;
  final Color? buttonColor;
  final Color? textColor;
  final double? textSize;
  final Color? btnBorderColor;
  final double? borderRadies;

  CustomMainButton({
    Key? key,
    required this.onTap,
    required this.text,
    this.height,
    this.width,
    this.isEnabled = true,
    this.forceTap = false,
    this.showTrailingArrows = false,
    this.buttonColor,
    this.textColor,
    this.textSize,
    this.btnBorderColor,
    this.borderRadies = 18,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool canTap = isEnabled || forceTap;

    return GestureDetector(
      onTap: canTap ? onTap : null,
      child: Container(
        height: height ?? 60.h,
        width: width ?? double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          color: isEnabled
              ? appTheme.colorFF2563
              : (buttonColor ?? appTheme.colorF2F4F7),
          borderRadius: BorderRadius.circular(borderRadies ?? 18.r),
          border: Border.all(
            color: isEnabled
                ? Colors.transparent
                : btnBorderColor ?? appTheme.colorDBDCDF,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyleHelper.instance.title20SemiBold.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: isEnabled ? 18 : textSize,
                color: isEnabled
                    ? appTheme.white
                    : (textColor ?? appTheme.colorFF6670),
              ),
            ),
            if (showTrailingArrows) ...[
              SizedBox(width: 12.w),
              Row(
                children: List.generate(3, (index) {
                  final opacities = [0.4, 0.7, 1.0];
                  return Padding(
                    padding: EdgeInsets.only(left: index == 0 ? 0 : 4.w),
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: appTheme.white.withOpacity(opacities[index]),
                      size: 14,
                    ),
                  );
                }),
              )
            ]
          ],
        ),
      ),
    );
  }
}
