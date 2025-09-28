import 'package:shared_preferences/shared_preferences.dart';

class OnboardingServices {
  static late SharedPreferences prefs;

  static initSharedPrefrenceStorage() async {
    prefs = await SharedPreferences.getInstance();
  }

  static bool isFristTime() {
    bool fristTime = prefs.getBool("fristTime") ?? true;
    return fristTime;
  }

 static setFristTime() {
    prefs.setBool("fristTime", false);
  }
}
