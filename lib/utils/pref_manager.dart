import 'package:shared_preferences/shared_preferences.dart';

class PrefManager {
  static const String userName = 'userName';
  static const String mobile = 'mobile';

  static saveUserName(String userName) async {
    await SharedPreferences.getInstance().then(
      (prefs) => prefs.setString(PrefManager.userName, userName),
    );
  }

  static saveMobile(String mobile) async {
    await SharedPreferences.getInstance().then(
      (prefs) => prefs.setString(PrefManager.mobile, mobile),
    );
  }

  static getUserName() async {
    return await SharedPreferences.getInstance().then(
      (prefs) => prefs.getString(PrefManager.userName),
    );
  }

  static getMobile() async {
    return await SharedPreferences.getInstance().then(
      (prefs) => prefs.getString(PrefManager.mobile),
    );
  }

  static clear() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
