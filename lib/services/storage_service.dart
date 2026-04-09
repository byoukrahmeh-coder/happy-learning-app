import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const _premiumKey = 'premium_unlocked';
  static const _languageKey = 'language_code';
  static const _soundKey = 'sound_enabled';
  static const _musicKey = 'music_enabled';
  static const _starsPrefix = 'level_stars_';

  Future<SharedPreferences> get _prefs async => SharedPreferences.getInstance();

  Future<bool> loadPremiumUnlocked() async {
    final prefs = await _prefs;
    return prefs.getBool(_premiumKey) ?? false;
  }

  Future<void> savePremiumUnlocked(bool value) async {
    final prefs = await _prefs;
    await prefs.setBool(_premiumKey, value);
  }

  Future<String> loadLanguageCode() async {
    final prefs = await _prefs;
    return prefs.getString(_languageKey) ?? 'en';
  }

  Future<void> saveLanguageCode(String code) async {
    final prefs = await _prefs;
    await prefs.setString(_languageKey, code);
  }

  Future<bool> loadSoundEnabled() async {
    final prefs = await _prefs;
    return prefs.getBool(_soundKey) ?? true;
  }

  Future<void> saveSoundEnabled(bool value) async {
    final prefs = await _prefs;
    await prefs.setBool(_soundKey, value);
  }

  Future<bool> loadMusicEnabled() async {
    final prefs = await _prefs;
    return prefs.getBool(_musicKey) ?? true;
  }

  Future<void> saveMusicEnabled(bool value) async {
    final prefs = await _prefs;
    await prefs.setBool(_musicKey, value);
  }

  Future<Map<int, int>> loadStars() async {
    final prefs = await _prefs;
    final result = <int, int>{};
    for (var level = 1; level <= 12; level++) {
      result[level] = prefs.getInt('$_starsPrefix$level') ?? 0;
    }
    return result;
  }

  Future<void> saveStars(int level, int stars) async {
    final prefs = await _prefs;
    final current = prefs.getInt('$_starsPrefix$level') ?? 0;
    if (stars > current) {
      await prefs.setInt('$_starsPrefix$level', stars);
    }
  }
}
