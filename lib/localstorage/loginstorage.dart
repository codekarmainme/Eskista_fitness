import 'package:shared_preferences/shared_preferences.dart';
class Loginstorage{
  Future<void> saveLoginStatus(bool isLoggedIn) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isLoggedin', isLoggedIn);

}
Future<bool> getLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLoggedin') ?? false; // Default to `false` if null
  }
}