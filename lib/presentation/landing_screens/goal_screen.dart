import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parag_s_application/routes/pages.dart';
import 'package:parag_s_application/widgets/custom_main_button.dart';
import 'package:parag_s_application/widgets/custom_text_field.dart';
import '../../core/app_export.dart';
import 'controller/landing_screen_controller.dart';

class GoalScreen extends StatelessWidget {
  final controller = Get.find<LandingScreenController>();
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _goalController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 48.h),
            child: Column(
              children: [
                _buildProgressBar(2),
                SizedBox(height: 40.h),
                Text(
                  "What's Your Goal?",
                  style: TextStyleHelper.instance.headline24SemiBold.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo[900],
                    fontSize: 28.fSize,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 100.h),
                CustomInputField(
                  controller: _goalController,
                  hintText: 'Your Goal*',
                  keyboardType: TextInputType.number,
                  validator: (val) => controller.validateGoal(val!),
                ),
                Divider(),
                SizedBox(height: 8.h),
                Text(
                  'Goal Must Be Greater Than Current Max',
                  style: TextStyleHelper.instance.body14Medium,
                ),
                Spacer(),
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(Icons.arrow_back_ios),
                    ),
                    Expanded(
                      child: CustomMainButton(
                        text: "Continue",
                        height: 60.h,showTrailingArrows: true,
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            controller.goalPushup.value = _goalController.text;
                            Get.toNamed(Routes.complateSetup);
                          }
                        },
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar(int step) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _circle(step == 1),
        SizedBox(width: 10.h),
        _circle(step == 2),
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
