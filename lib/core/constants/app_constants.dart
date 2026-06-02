// ============================================================
//  Space Connect — Global Solution FIAP 2026
//  Integrantes:
//    Felipe Mion de Andrade  — RM 553715
//    Enzo Croquer            — RM 553213
//    Samuel Guilherme Monte  — RM 554154
// ============================================================

class AppConstants {
  AppConstants._();

  // ── NASA API ──────────────────────────────────────────────
  // Substitua DEMO_KEY por sua chave em: https://api.nasa.gov/
  static const String nasaApiKey  = 'DEMO_KEY';
  static const String nasaBaseUrl = 'https://api.nasa.gov';

  // Endpoint DONKI — Solar Flares (eventos espaciais reais)
  static const String donkiFlrUrl = '$nasaBaseUrl/DONKI/FLR';
  // Endpoint DONKI — Geomagnetic Storms
  static const String donkiGstUrl = '$nasaBaseUrl/DONKI/GST';
  // Endpoint DONKI — CME (Coronal Mass Ejection)
  static const String donkiCmeUrl = '$nasaBaseUrl/DONKI/CME';

  // ── SharedPreferences keys ────────────────────────────────
  static const String keyFavorites      = 'favorites_list';
  static const String keyCachedDebris   = 'cached_debris';
  static const String keyLastFetch      = 'last_fetch_ts';
  static const String keyAlertsEnabled  = 'alerts_enabled';

  // ── App ───────────────────────────────────────────────────
  static const String appName    = 'Space Connect';
  static const String appVersion = '1.0.0';

  // Cache TTL: 15 minutos
  static const Duration cacheTtl = Duration(minutes: 15);
}
