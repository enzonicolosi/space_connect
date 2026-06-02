import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/debris_model.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/local_storage_service.dart';

/// REPOSITORY — única fonte de dados para debris.
/// Estratégia offline-first:
///   1. Se cache válido → retorna cache do SharedPreferences
///   2. Tenta API NASA DONKI → converte para DebrisModel → salva cache
///   3. Se API falhar → retorna dados mock
class DebrisRepository {
  final LocalStorageService _storage;

  DebrisRepository(this._storage);

  Future<List<DebrisModel>> getDebrisList() async {
    // 1. Cache válido?
    if (_storage.isCacheValid()) {
      final cached = _storage.getCachedDebris();
      if (cached != null && cached.isNotEmpty) {
        return cached.map(DebrisModel.fromJson).toList();
      }
    }

    // 2. Tenta API NASA
    try {
      final list = await _fetchFromNasa();
      // Salva no cache
      await _storage.cacheDebrisList(list.map((d) => d.toJson()).toList());
      return list;
    } catch (_) {
      // 3. Fallback: dados mock
      final mock = _getMockData();
      await _storage.cacheDebrisList(mock.map((d) => d.toJson()).toList());
      return mock;
    }
  }

  /// Consome NASA DONKI Solar Flares e mapeia para DebrisModel.
  /// Solar Flares são eventos espaciais reais com data, classe e região.
  Future<List<DebrisModel>> _fetchFromNasa() async {
    final now   = DateTime.now();
    final start = DateTime(now.year, now.month - 1, now.day);
    final url   = Uri.parse(
      '${AppConstants.donkiFlrUrl}'
      '?startDate=${_fmt(start)}'
      '&endDate=${_fmt(now)}'
      '&api_key=${AppConstants.nasaApiKey}',
    );

    final response = await http.get(url).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) throw Exception('NASA API error: ${response.statusCode}');

    final List<dynamic> data = jsonDecode(response.body);
    if (data.isEmpty) return _getMockData();

    return data.asMap().entries.map((entry) {
      final i    = entry.key;
      final json = entry.value as Map<String, dynamic>;

      final classType = json['classType'] as String? ?? 'C1.0';
      final risk      = _flrClassToRisk(classType);
      final begin     = json['beginTime'] as String? ?? DateTime.now().toIso8601String();

      return DebrisModel(
        id:         'FLR-${json['flrID'] ?? i}',
        name:       'Solar Flare ${json['classType'] ?? 'C1.0'} — Região ${json['activeRegionNum'] ?? '####'}',
        altitude:   400.0 + (i * 37.5) % 600,
        velocity:   7.2 + (i * 0.3) % 1.5,
        size:       0.05 + (i * 0.18) % 2.0,
        riskLevel:  risk,
        origin:     'NASA DONKI — Solar Flare ${json['classType'] ?? ''}',
        detectedAt: DateTime.tryParse(begin) ?? DateTime.now(),
        sourceUrl:  json['link'] as String?,
      );
    }).toList();
  }

  String _fmt(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2,'0')}-${d.day.toString().padLeft(2,'0')}';

  String _flrClassToRisk(String cls) {
    if (cls.startsWith('X')) return 'critical';
    if (cls.startsWith('M')) return 'high';
    if (cls.startsWith('C')) return 'medium';
    return 'low';
  }

  // ── Mock (fallback) ───────────────────────────────────────
  List<DebrisModel> _getMockData() => [
    DebrisModel(id: 'DEB-001', name: 'COSMOS 2251 Fragment',  altitude: 780.5, velocity: 7.8, size: 0.32, riskLevel: 'critical', origin: 'Colisão Cosmos 2251 (2009)',  detectedAt: DateTime.now().subtract(const Duration(hours: 2))),
    DebrisModel(id: 'DEB-002', name: 'SL-16 R/B Fragment',    altitude: 650.2, velocity: 7.6, size: 0.18, riskLevel: 'high',     origin: 'Foguete Zenit-2',             detectedAt: DateTime.now().subtract(const Duration(hours: 5))),
    DebrisModel(id: 'DEB-003', name: 'FENGYUN 1C Frag',       altitude: 820.0, velocity: 7.9, size: 0.09, riskLevel: 'medium',   origin: 'Teste ASAT China (2007)',     detectedAt: DateTime.now().subtract(const Duration(hours: 8))),
    DebrisModel(id: 'DEB-004', name: 'IRIDIUM 33 Fragment',   altitude: 485.3, velocity: 7.6, size: 0.05, riskLevel: 'low',      origin: 'Colisão Iridium (2009)',      detectedAt: DateTime.now().subtract(const Duration(hours: 12))),
    DebrisModel(id: 'DEB-005', name: 'DELTA II Stage',        altitude: 905.7, velocity: 7.4, size: 1.20, riskLevel: 'high',     origin: 'NASA Delta II Rocket',        detectedAt: DateTime.now().subtract(const Duration(hours: 1))),
    DebrisModel(id: 'DEB-006', name: 'Unknown Fragment K-12', altitude: 560.1, velocity: 7.7, size: 0.03, riskLevel: 'low',      origin: 'Origem desconhecida',         detectedAt: DateTime.now().subtract(const Duration(hours: 20))),
    DebrisModel(id: 'DEB-007', name: 'BREEZE-M Stage',        altitude: 740.0, velocity: 7.5, size: 2.10, riskLevel: 'critical', origin: 'Roscosmos Breeze-M',          detectedAt: DateTime.now().subtract(const Duration(minutes: 45))),
    DebrisModel(id: 'DEB-008', name: 'SPOT 1 Solar Panel',    altitude: 820.4, velocity: 7.4, size: 0.45, riskLevel: 'medium',   origin: 'Satélite SPOT 1 (ESA)',       detectedAt: DateTime.now().subtract(const Duration(hours: 16))),
  ];
}
