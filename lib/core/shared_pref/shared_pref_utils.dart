import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class SharedPrefUtils {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> saveToken(String token, String name) async {
    _prefs?.setString('token', token);
    _prefs?.setString('name', name);
  }

  Future<List<String?>> getToken() async {
    return [_prefs?.getString('token'), _prefs?.getString('name')];
  }
}
