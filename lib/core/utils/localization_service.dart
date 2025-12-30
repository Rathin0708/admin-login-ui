import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class LocalizationService extends ChangeNotifier {
  String _languageCode = LanguageCodes.english;

  String get languageCode => _languageCode;

  // Get the current language map
  Map<String, String> get currentLanguageMap {
    switch (_languageCode) {
      case LanguageCodes.hindi:
        return AppConstants.hi;
      default:
        return AppConstants.en;
    }
  }

  // Get localized string
  String getString(String key) {
    return currentLanguageMap[key] ?? key;
  }

  // Change language
  void changeLanguage(String languageCode) {
    if (_languageCode != languageCode) {
      _languageCode = languageCode;
      notifyListeners();
    }
  }

  // Get all supported languages
  List<Locale> get supportedLocales {
    return [
      Locale(LanguageCodes.english),
      Locale(LanguageCodes.hindi),
      // Add more locales as needed
    ];
  }
}

// Localization delegate
class AppLocalizationsDelegate extends LocalizationsDelegate<LocalizationService> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return [
      LanguageCodes.english,
      LanguageCodes.hindi,
      // Add more language codes as needed
    ].contains(locale.languageCode);
  }

  @override
  Future<LocalizationService> load(Locale locale) async {
    LocalizationService localizationService = LocalizationService();
    localizationService.changeLanguage(locale.languageCode);
    return localizationService;
  }

  @override
  bool shouldReload(LocalizationsDelegate<LocalizationService> old) => false;
}

// Helper class to access localization
class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static Map<String, String> getLocalizations(Locale locale) {
    switch (locale.languageCode) {
      case LanguageCodes.hindi:
        return AppConstants.hi;
      default:
        return AppConstants.en;
    }
  }
  
  String getTranslated(String key) {
    Map<String, String> localizedStrings = getLocalizations(locale);
    return localizedStrings[key] ?? key;
  }
}