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

  const CustomMainButton({
    super.key,
    required this.onTap,
    required this.text,
    this.height,
    this.width,
    this.isEnabled = true,
    this.forceTap = false, // NEW: allow tap even if visually disabled
    this.showTrailingArrows = false,
    this.buttonColor,
    this.textColor, this.textSize,
  });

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
              : (buttonColor ?? const Color(0xFFF2F4F7)),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isEnabled ? Colors.transparent : const Color(0xFFDBDCDF),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyleHelper.instance.title20SemiBold.copyWith(
                fontWeight: FontWeight.w600,
                fontSize:isEnabled ? 18.fSize : textSize,
                color: isEnabled ? Colors.white : (textColor ?? const Color(0xFF667085)),
              ),
            ),
            if (showTrailingArrows) ...[
              SizedBox(width: 12.w),
              Row(
                children: List.generate(3, (index) {
                  return Padding(
                    padding: EdgeInsets.only(left: index == 0 ? 0 : 4.w),
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white.withOpacity(0.6),
                      size: 14.fSize,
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
