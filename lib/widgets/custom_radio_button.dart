import 'package:flutter/material.dart';
import '../core/app_export.dart';

/**
 * CustomRadioButton - A customizable radio button widget
 * 
 * A reusable radio button component that wraps Flutter's Radio widget
 * with customizable styling and responsive design.
 * 
 * @param value - The value this radio button represents
 * @param groupValue - The currently selected value in the radio group
 * @param onChanged - Callback function when selection changes
 * @param activeColor - Color when the radio is selected
 * @param fillColor - Color when the radio is not selected
 * @param focusColor - Color when the radio is focused
 * @param size - Size of the radio button
 */
class CustomRadioButton<T> extends StatelessWidget {
  const CustomRadioButton({
    Key? key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.activeColor,
    this.fillColor,
    this.focusColor,
    this.size,
  }) : super(key: key);

  /// The value this radio button represents
  final T value;

  /// The currently selected value in the radio group
  final T? groupValue;

  /// Callback function when selection changes
  final ValueChanged<T?>? onChanged;

  /// Color when the radio is selected
  final Color? activeColor;

  /// Color when the radio is not selected
  final Color? fillColor;

  /// Color when the radio is focused
  final Color? focusColor;

  /// Size of the radio button
  final double? size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size ?? 24.h,
      width: size ?? 24.h,
      child: Radio<T>(
        value: value,
        groupValue: groupValue,
        onChanged: onChanged,
        activeColor: activeColor ?? appTheme.colorFF2563,
        fillColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
            return activeColor ?? appTheme.colorFF2563;
          }
          return fillColor ?? appTheme.colorFFD1D5;
        }),
        focusColor: focusColor ?? appTheme.colorFF3B82,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}
