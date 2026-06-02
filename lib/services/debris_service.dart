import '../models/debris_model.dart';

class DebrisService {
  Future<List<DebrisItem>> fetchDebrisList() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _mockData;
  }

  Future<Map<String, int>> fetchRiskSummary() async {
    final list = await fetchDebrisList();
    return {
      'critical': list.where((d) => d.riskLevel == 'critical').length,
      'high':     list.where((d) => d.riskLevel == 'high').length,
      'medium':   list.where((d) => d.riskLevel == 'medium').length,
      'low':      list.where((d) => d.riskLevel == 'low').length,
    };
  }

  static final List<DebrisItem> _mockData = [
    DebrisItem(id: 'DEB-001', name: 'COSMOS 2251 Fragment',  altitude: 780.5, velocity: 7.8, size: 0.32, riskLevel: 'critical', origin: 'Colisão Cosmos 2251 (2009)',    detectedAt: DateTime.now().subtract(const Duration(hours: 2))),
    DebrisItem(id: 'DEB-002', name: 'SL-16 R/B Fragment',    altitude: 650.2, velocity: 7.6, size: 0.18, riskLevel: 'high',     origin: 'Foguete Zenit-2',               detectedAt: DateTime.now().subtract(const Duration(hours: 5))),
    DebrisItem(id: 'DEB-003', name: 'FENGYUN 1C Frag',       altitude: 820.0, velocity: 7.9, size: 0.09, riskLevel: 'medium',   origin: 'Teste ASAT China (2007)',        detectedAt: DateTime.now().subtract(const Duration(hours: 8))),
    DebrisItem(id: 'DEB-004', name: 'IRIDIUM 33 Fragment',   altitude: 485.3, velocity: 7.6, size: 0.05, riskLevel: 'low',      origin: 'Colisão Iridium (2009)',         detectedAt: DateTime.now().subtract(const Duration(hours: 12))),
    DebrisItem(id: 'DEB-005', name: 'DELTA II Stage',        altitude: 905.7, velocity: 7.4, size: 1.20, riskLevel: 'high',     origin: 'NASA Delta II Rocket',           detectedAt: DateTime.now().subtract(const Duration(hours: 1))),
    DebrisItem(id: 'DEB-006', name: 'Unknown Fragment K-12', altitude: 560.1, velocity: 7.7, size: 0.03, riskLevel: 'low',      origin: 'Origem desconhecida',            detectedAt: DateTime.now().subtract(const Duration(hours: 20))),
    DebrisItem(id: 'DEB-007', name: 'BREEZE-M Stage',        altitude: 740.0, velocity: 7.5, size: 2.10, riskLevel: 'critical', origin: 'Roscosmos Breeze-M',             detectedAt: DateTime.now().subtract(const Duration(minutes: 45))),
    DebrisItem(id: 'DEB-008', name: 'SPOT 1 Panel',          altitude: 820.4, velocity: 7.4, size: 0.45, riskLevel: 'medium',   origin: 'Satélite SPOT 1 (ESA)',          detectedAt: DateTime.now().subtract(const Duration(hours: 16))),
  ];
}
