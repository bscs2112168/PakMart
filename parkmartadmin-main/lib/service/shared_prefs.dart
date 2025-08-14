import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  SharedPrefs._();

  static final SharedPrefs _instance = SharedPrefs._();

  factory SharedPrefs() {
    return _instance;
  }

  SharedPreferences? _prefs;

  /// Initialize SharedPreferences (should be called in main)
  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// Store user ID
  Future<void> saveSellerId(String userId) async {
    final res = await _prefs?.setString('seller_id', userId);
    print(res);
  }

  /// Retrieve user ID
  String? getUserId() {
    return _prefs?.getString('seller_id');
  }

  /// Remove user ID
  Future<void> clearUserId() async {
    final res = await _prefs?.remove('seller_id');

    print(res);
  }
}
