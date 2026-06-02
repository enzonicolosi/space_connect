import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';

/// Serviço de persistência local usando SharedPreferences.
/// Responsável por: favoritos, cache de debris e configurações.
class LocalStorageService {
  static LocalStorageService? _instance;
  late SharedPreferences _prefs;

  LocalStorageService._();

  static Future<LocalStorageService> getInstance() async {
    if (_instance == null) {
      _instance = LocalStorageService._();
      _instance!._prefs = await SharedPreferences.getInstance();
    }
    return _instance!;
  }

  // ── Favoritos ─────────────────────────────────────────────

  List<String> getFavoriteIds() {
    return _prefs.getStringList(AppConstants.keyFavorites) ?? [];
  }

  Future<void> addFavorite(String id) async {
    final list = getFavoriteIds();
    if (!list.contains(id)) {
      list.add(id);
      await _prefs.setStringList(AppConstants.keyFavorites, list);
    }
  }

  Future<void> removeFavorite(String id) async {
    final list = getFavoriteIds();
    list.remove(id);
    await _prefs.setStringList(AppConstants.keyFavorites, list);
  }

  bool isFavorite(String id) => getFavoriteIds().contains(id);

  // ── Cache de debris ───────────────────────────────────────

  Future<void> cacheDebrisList(List<Map<String, dynamic>> data) async {
    await _prefs.setString(AppConstants.keyCachedDebris, jsonEncode(data));
    await _prefs.setString(
        AppConstants.keyLastFetch, DateTime.now().toIso8601String());
  }

  List<Map<String, dynamic>>? getCachedDebris() {
    final raw = _prefs.getString(AppConstants.keyCachedDebris);
    if (raw == null) return null;
    final list = jsonDecode(raw) as List;
    return list.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  bool isCacheValid() {
    final ts = _prefs.getString(AppConstants.keyLastFetch);
    if (ts == null) return false;
    final last = DateTime.tryParse(ts);
    if (last == null) return false;
    return DateTime.now().difference(last) < AppConstants.cacheTtl;
  }

  // ── Configurações ─────────────────────────────────────────

  bool getAlertsEnabled() =>
      _prefs.getBool(AppConstants.keyAlertsEnabled) ?? true;

  Future<void> setAlertsEnabled(bool value) async =>
      _prefs.setBool(AppConstants.keyAlertsEnabled, value);

  Future<void> clearAll() async => _prefs.clear();
}
