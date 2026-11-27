import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageOption {
  const LanguageOption({
    required this.name,
    required this.englishName,
    required this.code,
    required this.flagEmoji,
    this.locale,
    this.flagAsset,
  });

  final String name;
  final String englishName;

  /// Persisted identifier: `'system'` or a BCP-47/ARB tag such as `'en'`,
  /// `'es_419'`, `'ar'`, `'zh_Hant'`.
  final String code;
  final String flagEmoji;
  final Locale? locale;
  final String? flagAsset;

  static const String systemCode = 'system';

  static const LanguageOption system = LanguageOption(
    name: 'System Default',
    englishName: 'Automatic',
    code: systemCode,
    flagEmoji: '🌐',
  );

  /// 27 global languages prioritizing Latin America, MENA, Southeast Asia,
  /// South Asia, East Asia, CIS, and Europe.
  static const List<LanguageOption> all = [
    system,
    LanguageOption(
      name: 'English',
      englishName: 'English',
      code: 'en',
      flagEmoji: '🇺🇸',
      locale: Locale('en'),
      flagAsset: 'assets/images/flags/ic_flag_en.png',
    ),
    // Latin America & Iberia
    LanguageOption(
      name: 'Español (Latinoamérica)',
      englishName: 'Spanish (Latin America)',
      code: 'es_419',
      flagEmoji: '🇲🇽',
      locale: Locale('es', '419'),
    ),
    LanguageOption(
      name: 'Español (España)',
      englishName: 'Spanish (Spain)',
      code: 'es',
      flagEmoji: '🇪🇸',
      locale: Locale('es'),
      flagAsset: 'assets/images/flags/ic_flag_es.png',
    ),
    LanguageOption(
      name: 'Português (Brasil)',
      englishName: 'Portuguese (Brazil)',
      code: 'pt',
      flagEmoji: '🇧🇷',
      locale: Locale('pt'),
      flagAsset: 'assets/images/flags/ic_flag_pt.png',
    ),
    // MENA (Middle East & North Africa)
    LanguageOption(
      name: 'العربية',
      englishName: 'Arabic',
      code: 'ar',
      flagEmoji: '🇸🇦',
      locale: Locale('ar'),
    ),
    LanguageOption(
      name: 'Türkçe',
      englishName: 'Turkish',
      code: 'tr',
      flagEmoji: '🇹🇷',
      locale: Locale('tr'),
    ),
    LanguageOption(
      name: 'עברית',
      englishName: 'Hebrew',
      code: 'he',
      flagEmoji: '🇮🇱',
      locale: Locale('he'),
    ),
    LanguageOption(
      name: 'فارسی',
      englishName: 'Persian',
      code: 'fa',
      flagEmoji: '🇮🇷',
      locale: Locale('fa'),
    ),
    LanguageOption(
      name: 'اردو',
      englishName: 'Urdu',
      code: 'ur',
      flagEmoji: '🇵🇰',
      locale: Locale('ur'),
    ),
    // Southeast Asia & South Asia
    LanguageOption(
      name: 'Bahasa Indonesia',
      englishName: 'Indonesian',
      code: 'id',
      flagEmoji: '🇮🇩',
      locale: Locale('id'),
      flagAsset: 'assets/images/flags/ic_flag_in.png',
    ),
    LanguageOption(
      name: 'Tiếng Việt',
      englishName: 'Vietnamese',
      code: 'vi',
      flagEmoji: '🇻🇳',
      locale: Locale('vi'),
      flagAsset: 'assets/images/flags/ic_flag_vi.png',
    ),
    LanguageOption(
      name: 'ภาษาไทย',
      englishName: 'Thai',
      code: 'th',
      flagEmoji: '🇹🇭',
      locale: Locale('th'),
      flagAsset: 'assets/images/flags/ic_flag_th.png',
    ),
    LanguageOption(
      name: 'Filipino',
      englishName: 'Filipino / Tagalog',
      code: 'fil',
      flagEmoji: '🇵🇭',
      locale: Locale('fil'),
      flagAsset: 'assets/images/flags/ic_flag_phi.png',
    ),
    LanguageOption(
      name: 'Bahasa Melayu',
      englishName: 'Malay',
      code: 'ms',
      flagEmoji: '🇲🇾',
      locale: Locale('ms'),
    ),
    LanguageOption(
      name: 'हिन्दी',
      englishName: 'Hindi',
      code: 'hi',
      flagEmoji: '🇮🇳',
      locale: Locale('hi'),
      flagAsset: 'assets/images/flags/ic_flag_hi.png',
    ),
    LanguageOption(
      name: 'বাংলা',
      englishName: 'Bengali',
      code: 'bn',
      flagEmoji: '🇧🇩',
      locale: Locale('bn'),
    ),
    // East Asia
    LanguageOption(
      name: '简体中文',
      englishName: 'Chinese (Simplified)',
      code: 'zh',
      flagEmoji: '🇨🇳',
      locale: Locale('zh'),
    ),
    LanguageOption(
      name: '繁體中文',
      englishName: 'Chinese (Traditional)',
      code: 'zh_Hant',
      flagEmoji: '🇹🇼',
      locale: Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    ),
    LanguageOption(
      name: '日本語',
      englishName: 'Japanese',
      code: 'ja',
      flagEmoji: '🇯🇵',
      locale: Locale('ja'),
      flagAsset: 'assets/images/flags/ic_flag_ja.png',
    ),
    LanguageOption(
      name: '한국어',
      englishName: 'Korean',
      code: 'ko',
      flagEmoji: '🇰🇷',
      locale: Locale('ko'),
      flagAsset: 'assets/images/flags/ic_flag_ko.png',
    ),
    // CIS & Europe
    LanguageOption(
      name: 'Русский',
      englishName: 'Russian',
      code: 'ru',
      flagEmoji: '🇷🇺',
      locale: Locale('ru'),
    ),
    LanguageOption(
      name: 'Українська',
      englishName: 'Ukrainian',
      code: 'uk',
      flagEmoji: '🇺🇦',
      locale: Locale('uk'),
    ),
    LanguageOption(
      name: 'Français',
      englishName: 'French',
      code: 'fr',
      flagEmoji: '🇫🇷',
      locale: Locale('fr'),
      flagAsset: 'assets/images/flags/ic_flag_fr.png',
    ),
    LanguageOption(
      name: 'Deutsch',
      englishName: 'German',
      code: 'de',
      flagEmoji: '🇩🇪',
      locale: Locale('de'),
    ),
    LanguageOption(
      name: 'Italiano',
      englishName: 'Italian',
      code: 'it',
      flagEmoji: '🇮🇹',
      locale: Locale('it'),
      flagAsset: 'assets/images/flags/ic_flag_it.png',
    ),
    LanguageOption(
      name: 'Polski',
      englishName: 'Polish',
      code: 'pl',
      flagEmoji: '🇵🇱',
      locale: Locale('pl'),
    ),
    LanguageOption(
      name: 'Nederlands',
      englishName: 'Dutch',
      code: 'nl',
      flagEmoji: '🇳🇱',
      locale: Locale('nl'),
    ),
  ];

  static String normalizeLegacyCode(String code) {
    switch (code) {
      case 'in':
        return 'id';
      case 'phi':
      case 'tl':
        return 'fil';
      default:
        return code;
    }
  }

  static LanguageOption byCode(String code) {
    final normalized = normalizeLegacyCode(code);
    return all.firstWhere(
      (l) => l.code == normalized,
      orElse: () => system,
    );
  }
}

class AppPrefs extends ChangeNotifier {
  AppPrefs._(this._prefs);

  static const _kOnboardingDone = 'onboarding_done';
  static const _kLanguage = 'language_code';
  static const _kLineBoil = 'line_boil_enabled';
  static const _kShowGrid = 'show_grid_enabled';

  final SharedPreferences _prefs;

  SharedPreferences get raw => _prefs;

  static Future<AppPrefs> load() async {
    final prefs = await SharedPreferences.getInstance();
    return AppPrefs._(prefs);
  }

  bool get onboardingDone => _prefs.getBool(_kOnboardingDone) ?? false;
  Future<void> setOnboardingDone(bool value) =>
      _prefs.setBool(_kOnboardingDone, value);

  String get languageCode => LanguageOption.normalizeLegacyCode(
        _prefs.getString(_kLanguage) ?? LanguageOption.systemCode,
      );

  /// Returns `null` when set to System Default so Flutter automatically matches
  /// the OS language (including Latin American Spanish, Arabic RTL, etc.).
  Locale? get locale => LanguageOption.byCode(languageCode).locale;

  Future<void> setLanguageCode(String code) async {
    final normalized = LanguageOption.normalizeLegacyCode(code);
    await _prefs.setString(_kLanguage, normalized);
    notifyListeners();
  }

  bool get lineBoilEnabled => _prefs.getBool(_kLineBoil) ?? true;
  Future<void> setLineBoilEnabled(bool value) =>
      _prefs.setBool(_kLineBoil, value);

  bool get showGrid => _prefs.getBool(_kShowGrid) ?? true;
  Future<void> setShowGrid(bool value) => _prefs.setBool(_kShowGrid, value);
}
