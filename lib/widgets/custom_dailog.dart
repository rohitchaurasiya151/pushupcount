import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
  }) : super(key: key);

  static void show({
    required BuildContext context,
    required String title,
    required String subTitle,
    required String semiSubTitle,
    required String buttonOneText,
    required String buttonTwoText,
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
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
            const SizedBox(height: 8),
            const Divider(color: Color(0xFFE5E7EB)),
            const SizedBox(height: 16),
            Text(
              subTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                color: const Color(0xFF1F2F67),
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              semiSubTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,fontWeight: FontWeight.w400,
                color: const Color(0xFF818DA6),
              ),
            ),
            const SizedBox(height: 24),
          Column(
              children: [
                customButtonOne ??
                    CustomMainButton(
                      onTap: () {
                        Get.back();
                        onButtonOneTap?.call();
                      },
                      text: buttonOneText,
                      buttonColor: Theme.of(context).primaryColor, 
                      textColor: Colors.white,  
                    ),
                const SizedBox(height: 8),
                customButtonTwo ??
                    CustomMainButton(
                      forceTap: true,
                      isEnabled: false,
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