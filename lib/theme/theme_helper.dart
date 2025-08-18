import 'package:flutter/material.dart';
import '../core/app_export.dart';
import '../core/utils/pref_utils.dart';

LightCodeColors get appTheme => ThemeHelper().themeColor();
ThemeData get theme => ThemeHelper().themeData();

/// Helper class for managing themes and colors.

// ignore_for_file: must_be_immutable
class ThemeHelper {
  // The current app theme
  var _appTheme = PrefUtils().getThemeData();

  // A map of custom color themes supported by the app
  Map<String, LightCodeColors> _supportedCustomColor = {
    'lightCode': LightCodeColors()
  };

  // A map of color schemes supported by the app
  Map<String, ColorScheme> _supportedColorScheme = {
    'lightCode': ColorSchemes.lightCodeColorScheme
  };

  /// Returns the lightCode colors for the current theme.
  LightCodeColors _getThemeColors() {
    return _supportedCustomColor[_appTheme] ?? LightCodeColors();
  }

  /// Returns the current theme data.
  ThemeData _getThemeData() {
    var colorScheme =
        _supportedColorScheme[_appTheme] ?? ColorSchemes.lightCodeColorScheme;
    return ThemeData(
      useMaterial3: false,
      fontFamily: 'Rubik',
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,
    );
  }

  /// Returns the lightCode colors for the current theme.
  LightCodeColors themeColor() => _getThemeColors();

  /// Returns the current theme data.
  ThemeData themeData() => _getThemeData();
}

class ColorSchemes {
  static final lightCodeColorScheme = ColorScheme.light();
}

class LightCodeColors {
  // App Colors
  Color get black => Color(0xFF1E1E1E);
  Color get white => Color(0xFFFFFFFF);
  Color get gray50 => Color(0xFFF9FAFB);
  Color get gray200 => Color(0xFFE5E7EB); // strocke color
  Color get gray500 => Color(0xFF6B7280);
  Color get blue600 => Color(0xFF2563EB);
  Color get gray300 => Color(0xFFD1D5DB);

  // Additional Colors
  Color get whiteCustom => Colors.white;
  Color get blackCustom => Colors.black;
  Color get transparentCustom => Colors.transparent;
  Color get greyCustom => Colors.grey;
  Color get colorFFF9FA => Color(0xFFF9FAFB);
  Color get colorFFE4EC => Color(0xFFE4ECFB);
  Color get colorFFD9D9 => Color(0xFFD9D9D9);
  Color get colorFF1E2E => Color(0xFF1E2E67);
  Color get colorFF6670 => Color(0xFF667085);
  Color get colorFF2563 => Color(0xFF2563EB);
  Color get colorFF10B9 => Color(0xFF10B981);
  Color get colorFFE5E7 => Color(0xFFE5E7EB);
  Color get colorF2F4F7 => Color(0xFFF2F4F7);
  Color get colorFF6B72 => Color(0xFF6B7280);
  Color get color2D759C => Color(0x2D759CFF);
  Color get color2DA7D2 => Color(0x2DA7D2FD);
  Color get colorFFD1D5 => Color(0xFFD1D5DB);
  Color get colorFF3B82 => Color(0xFF3B82F6);
  Color get color051859 => Color(0xFF051859);
  Color get color7C7C7C => Color(0xFF7C7C7C);
  Color get colorDBDCDF => Color(0xFFDBDCDF);
  Color get color818DA6 => Color(0xFF818DA6);
  Color get color9398A3 => Color(0xFF9398A3);
  Color get color3B414D => Color(0xFF3B414D);
  Color get color1F2F67 => Color(0xFF1F2F67);
  Color get colorF9FAFB => Color(0xFFF9FAFB); // background
  Color get color09092F => Color(0xFF09092F);
  Color get color2D4DCC => Color(0xFF2D4DCC);
  Color get color2C68EC => Color(0xFF2C68EC);
  Color get colorD2E1FF => Color(0xFFD2E1FF);
  Color get colorC4D3F0 => Color(0xFFC4D3F0);
  Color get colorA7D2FE => Color(0xFFA7D2FE);
  Color get colorC5DDFF => Color(0xffC5DDFF);

  Color get colorD3160F => Color(0xFFD3160F);
  Color get colorDC262D => Color(0xFFDC262D);
  Color get color16A34A => Color(0xFF16A34A);
  Color get amberColor => Colors.amber;

  Color get color6B7280 => Color(0xFF6B7280); // divider

  // Color Shades - Each shade has its own dedicated constant
  Color get grey200 => Colors.grey.shade200;
  Color get grey100 => Colors.grey.shade100;
}
