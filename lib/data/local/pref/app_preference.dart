import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  static SharedPreferences? instance;

  AppPreferences._internal();

  static Future<SharedPreferences> init() async {
    instance = await SharedPreferences.getInstance();
    return instance!;
  }

  static Future<dynamic> get(String key, dynamic defValue) async {
    if (defValue is int) {
      return instance?.getInt(key) ?? defValue;
    } else if (defValue is double) {
      return instance?.getDouble(key) ?? defValue;
    } else if (defValue is bool) {
      return instance?.getBool(key) ?? defValue;
    } else {
      return instance?.getString(key) ?? defValue ?? "";
    }
  }

  static Future<bool> put(String key, dynamic value) async {
    var preference = await init();
    if (value is int) {
      return preference
          .setInt(key, value)
          .onError((error, stackTrace) => Future.value(false));
    } else if (value is bool) {
      return preference
          .setBool(key, value)
          .onError((error, stackTrace) => Future.value(false));
    } else if (value is double) {
      return preference
          .setDouble(key, value)
          .onError((error, stackTrace) => Future.value(false));
    } else {
      return preference
          .setString(key, value.toString())
          .onError((error, stackTrace) => Future.value(false));
    }
  }
}
