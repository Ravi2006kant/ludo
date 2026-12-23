import 'package:shared_preferences/shared_preferences.dart';

class SharedPreference {
  void save() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("isLogin", true);

  }

Future<bool> loginget() async {
    final prefs = await SharedPreferences.getInstance();
   final know =  prefs.getBool("isLogin") ?? false;
return know;
  }
}
