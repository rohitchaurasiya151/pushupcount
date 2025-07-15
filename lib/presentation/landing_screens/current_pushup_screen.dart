import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';
import 'package:parag_s_application/widgets/custom_text_field.dart';
import '../../core/app_export.dart';
import 'controller/landing_screen_controller.dart';
import 'goal_screen.dart';

class CurrentPushupScreen extends StatelessWidget {
  final controller = Get.find<LandingScreenController>();
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _pushupController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 48.h),
                child: Column(
                  children: [
                    _buildProgressBar(1),
                    SizedBox(height: 40.h),
                    Text(
                      "How Many Push-Ups\nCan You Do Right Now?",
                      style: TextStyleHelper.instance.headline24SemiBold.copyWith(
                        fontWeight: FontWeight.bold,
                        color: appTheme.color051859,
                        fontSize: 28.fSize,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 100.h),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          CustomInputField(
                            controller: _pushupController,
                            hintText: 'Current Pushup*',
                            keyboardType: TextInputType.number,
                            validator: (val) => controller.validateCurrentPushup(val!),
                          ),
                          Divider(),
                          SizedBox(height: 8.h),
                          Text(
                            'Value Must Be Greater Than 0',
                            style: TextStyleHelper.instance.body14Medium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
              child: CustomMainButton(
                text: "Next",
                height: 60.h,showTrailingArrows: true,
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    controller.currentPushup.value = _pushupController.text;
                    
                    Get.to(() => GoalScreen());
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar(int step) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _circle(true),
        SizedBox(width: 10.h),
        _circle(false),
      ],
    );
  }

  Widget _circle(bool active) {
    return Container(
      height: 8.h,
      width: 40.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.h),
        color: active ? Colors.indigo : Colors.indigo.shade100,
      ),
    );
  }
}
