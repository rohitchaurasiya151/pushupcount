import 'package:flutter/material.dart';

import '../../../core/app_export.dart';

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
        color: appTheme.white,
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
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
                    fontSize: 16.sp,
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
              Divider(
                color: appTheme.gray200,
                thickness: 1,
                height: 0,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
 