// import 'package:shared_preferences/shared_preferences.dart';

// // ignore_for_file: must_be_immutable
// class PrefUtils {
//   PrefUtils() {
//     SharedPreferences.getInstance().then((value) {
//       _sharedPreferences = value;
//     });
//   }

//   static SharedPreferences? _sharedPreferences;

//   Future<void> init() async {
//     _sharedPreferences ??= await SharedPreferences.getInstance();
//     print('SharedPreference Initialized');
//   }

//   ///will clear all the data stored in preference
//   void clearPreferencesData() async {
//     _sharedPreferences!.clear();
//   }

//   Future<void> setThemeData(String value) {
//     return _sharedPreferences!.setString('themeData', value);
//   }

//   String getThemeData() {
//     try {
//       return _sharedPreferences!.getString('themeData')!;
//     } catch (e) {
//       return 'lightCode';
//     }
//   }
// }
import 'package:shared_preferences/shared_preferences.dart';

class PrefUtils {
  PrefUtils() {
    SharedPreferences.getInstance().then((value) {
      _sharedPreferences = value;
    });
  }

  static SharedPreferences? _sharedPreferences;

  Future<void> init() async {
    _sharedPreferences ??= await SharedPreferences.getInstance();
    print('SharedPreferences Initialized');
  }

  void clearPreferencesData() async {
    if (_sharedPreferences != null) {
      await _sharedPreferences!.clear();
    } else {
      print("SharedPreferences not initialized");
    }
  }

  Future<void> setThemeData(String value) async {
    if (_sharedPreferences != null) {
      await _sharedPreferences!.setString('themeData', value);
    } else {
      print("SharedPreferences not initialized");
    }
  }

  String getThemeData() {
    if (_sharedPreferences != null) {
      return _sharedPreferences!.getString('themeData') ?? 'lightCode';
    } else {
      print("SharedPreferences not initialized");
      return 'lightCode';
    }
  }
}
