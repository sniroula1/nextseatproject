import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';


class LanguageChangeController with ChangeNotifier {
  Locale _appLocale = const Locale('en');//current selected language.
  Locale get appLocale => _appLocale;//public getter to access _appLocale.

//to check if there's a previously saved language in SharedPreferences.
  LanguageChangeController() {
    _loadLocale();
  }

  //Load the saved language
  Future<void> _loadLocale() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String? code = sp.getString('language_code');

    if (code != null) {
      _appLocale = Locale(code);
      notifyListeners();
    }
  }

//Change the language and save it
  Future<void> changeLanguage(Locale locale) async {
    SharedPreferences sp = await SharedPreferences.getInstance();

    _appLocale = locale;

    await sp.setString('language_code', locale.languageCode);

    notifyListeners();
  }
}
