// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:parag_s_application/core/app_export.dart';
import 'package:parag_s_application/widgets/custom_image_view.dart';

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
    this.titleFontSize = 20,
    this.titleFontWeight = FontWeight.w600,
    this.centerTitle = false,
    this.elevation = 0.1,
    this.isBackArrow = false,
    this.onBackPressed,
  }) : super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + 12.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 137.h,
      backgroundColor: backgroundColor,
      elevation: elevation,
      centerTitle: centerTitle,
      titleSpacing: isBackArrow ? 0 : 20.w,
      title: isBackArrow
          ? Row(
              children: [
                SizedBox(
                  width: 17.w,
                ),
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: 
                  CustomImageView(imagePath: ImageConstant.roundedBackArrow,color: titleColor),
                   
                ),
                SizedBox(
                  width: 17.w,
                ),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: titleFontSize.sp,
                    fontWeight: titleFontWeight,
                    color: titleColor,
                  ),
                ),
              ],
            )
          : Text(
              title,
              style: TextStyle(
                fontSize: titleFontSize.sp,
                fontWeight: titleFontWeight,
                color: titleColor,
              ),
            ),
    );
  }
}
