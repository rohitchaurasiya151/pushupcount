// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:parag_s_application/core/app_export.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Color backgroundColor;
  final Color titleColor;
  final double titleFontSize;
  final FontWeight titleFontWeight;
  final bool centerTitle;
  final double elevation;
  final bool isBackArrow;
  final VoidCallback? onBackPressed;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.backgroundColor = Colors.white,
    this.titleColor = const Color(0xFF1F2F67),
    this.titleFontSize = 24,
    this.titleFontWeight = FontWeight.w600,
    this.centerTitle = false,
    this.elevation = 0.5,
    this.isBackArrow = false,
    this.onBackPressed,
  }) : super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + 12.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 137,
      backgroundColor: backgroundColor,
      elevation: elevation,
      centerTitle: centerTitle,
      titleSpacing: isBackArrow ? 0 : 20.w,
      title: Text(
        title,
        style: TextStyle(
          fontSize: titleFontSize.sp,
          fontWeight: titleFontWeight,
          color: titleColor,
        ),
      ),
      leading: isBackArrow
          ? IconButton(
              onPressed: onBackPressed ?? () => Get.back(),
              icon: SvgPicture.asset(
                ImageConstant.roundedBackArrow,
                color: titleColor,
              ),
            )
          : null,
    );
  }
}
