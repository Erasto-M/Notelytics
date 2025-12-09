import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {

 // set user logged in status
  Future<void> userLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("isLoggedIn", value);
  }

 // get user logged in status
  Future<bool> isUserLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey("isLoggedIn")) {
      return prefs.getBool("isLoggedIn") ?? false;
    }
    return false;
  }

// set first time user status
  Future<void> isFirstTimeUser(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("isFirstTimeUser", value);
  }

// get first time user status
  Future<bool> getIsFirstTimeUser() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey("isFirstTimeUser")) {
      return prefs.getBool("isFirstTimeUser") ?? true;
    }
    return true;
  }

// set email verified status
  Future<void> isEmailVerified(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("isEmailVerified", value);
  }

// get email verified status
  Future<bool> getIsEmailVerified() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey("isEmailVerified")) {
      return prefs.getBool("isEmailVerified") ?? false;
    }
    return false;
  }
}
