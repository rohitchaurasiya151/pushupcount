
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:parag_s_application/presentation/workout_screen/controller/workout_controller.dart';

import '../../../core/app_export.dart';
 
class SetCard extends StatelessWidget {
  final int setNumber;
  final int reps;
  final bool isExpanded;
  final bool isSelected;
  final VoidCallback onTap;

  const SetCard({
    Key? key,
    required this.setNumber,
    required this.reps,
    required this.isExpanded,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
   final controller = Get.find<WorkoutController>();
    final isCompleted = controller.isCompleted(setNumber - 1);

    return Card(
      elevation: 0,
      color: isExpanded ? const Color(0xFFA7D2FE).withOpacity(0.3) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.sp),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.sp),
        onTap: onTap,
        child: Padding(
          padding:   EdgeInsets.all(16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        'Set $setNumber: ',
                        style: TextStyle(
                          fontSize: 16.fSize,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? const Color(0xFF000000)
                              : const Color(0xFF000000).withOpacity(0.6),
                        ),
                      ),
                      Text(
                        '$reps Reps',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF7C7C7C).withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                    color: isCompleted ? Color(0xFF2563EB) : const Color(0xFF9CA3AF),
                    size: 24.sp,
                  ),
                ],
              ),
              if (isExpanded) ...[
                  SizedBox(height: 12.h),
                Center(
                  child: Lottie.asset(
                    ImageConstant.pushUplottie,  
                    width: 200.w,
                    height: 200.h,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}