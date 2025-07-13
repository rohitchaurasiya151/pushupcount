import 'package:flutter/material.dart';
import '../core/app_export.dart';

/// A helper class for managing text styles in the application
class TextStyleHelper {
  static TextStyleHelper? _instance;

  TextStyleHelper._();

  static TextStyleHelper get instance {
    _instance ??= TextStyleHelper._();
    return _instance!;
  }

  // Headline Styles
  // Medium-large text styles for section headers

  TextStyle get headline34SemiBold => TextStyle(
        fontSize: 34.fSize,
        fontWeight: FontWeight.w600,
        color: appTheme.colorFF1E2E,
      );

  TextStyle get headline24SemiBold => TextStyle(
        fontSize: 24.fSize,
        fontWeight: FontWeight.w600,
        color: appTheme.colorFF1E2E,
      );

  // Title Styles
  // Medium text styles for titles and subtitles

  TextStyle get title20RegularRoboto => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Roboto',
      );

  TextStyle get title20Medium => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w500,
        color: appTheme.colorFF1E2E,
      );

  TextStyle get title20SemiBold => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w600,
        color: appTheme.whiteCustom,
      );

  TextStyle get title18Medium => TextStyle(
        fontSize: 18.fSize,
        fontWeight: FontWeight.w500,
        color: appTheme.blackCustom,
      );

  TextStyle get title16Medium => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w500,
        color: appTheme.blackCustom,
      );

  TextStyle get title16 => TextStyle(
        fontSize: 16.fSize,
        color: appTheme.colorFF6B72,
      );

  // Body Styles
  // Standard text styles for body content

  TextStyle get body14Regular => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w400,
        color: appTheme.colorFF6670,
      );

  TextStyle get body14Medium => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w500,
        color: appTheme.colorFF6B72,
      );

  TextStyle get body12 => TextStyle(
        fontSize: 12.fSize,
      );
}
