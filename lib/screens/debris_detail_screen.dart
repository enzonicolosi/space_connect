import 'package:flutter/material.dart';
import '../models/debris_model.dart';
import '../widgets/risk_badge.dart';

class DebrisDetailScreen extends StatelessWidget {
  final DebrisItem debris;
  const DebrisDetailScreen({super.key, required this.debris});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(debris.id, style: const TextStyle(fontSize: 15))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: debris.riskColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: debris.riskColor.withOpacity(0.3)),
            ),
            child: Column(children: [
              Icon(Icons.satellite_alt_rounded, color: debris.riskColor, size: 52),
              const SizedBox(height: 12),
              Text(debris.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white), textAlign: TextAlign.center),
              const SizedBox(height: 8),
              RiskBadge(debris: debris, large: true),
            ]),
          ),
          const SizedBox(height: 24),
          _sec('Dados Orbitais'),
          const SizedBox(height: 12),
          _row(Icons.height_rounded,    'Altitude',          '${debris.altitude.toStringAsFixed(1)} km'),
          _row(Icons.speed_rounded,      'Velocidade',        '${debris.velocity.toStringAsFixed(1)} km/s'),
          _row(Icons.straighten_rounded, 'Tamanho estimado',  '${debris.size} metros'),
          const SizedBox(height: 24),
          _sec('Identificação'),
          const SizedBox(height: 12),
          _row(Icons.tag_rounded,         'ID do objeto', debris.id),
          _row(Icons.history_edu_rounded, 'Origem',       debris.origin),
          _row(Icons.access_time_rounded, 'Detectado em', _fmt(debris.detectedAt)),
          const SizedBox(height: 24),
          _sec('Análise de Risco'),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFF111827), borderRadius: BorderRadius.circular(14)),
            child: Text(_riskDesc(debris.riskLevel), style: const TextStyle(fontSize: 14, color: Colors.white70, height: 1.6)),
          ),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }

  static Widget _sec(String t) => Text(t.toUpperCase(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFFF6B35), letterSpacing: 1.5));

  static Widget _row(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(children: [
        Icon(icon, size: 16, color: Colors.white38),
        const SizedBox(width: 10),
        SizedBox(width: 130, child: Text(label, style: const TextStyle(fontSize: 13, color: Colors.white54))),
        Expanded(child: Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white))),
      ]),
    );
  }

  static String _fmt(DateTime dt) =>
      '${dt.day.toString().padLeft(2,'0')}/${dt.month.toString().padLeft(2,'0')}/${dt.year} '
      '${dt.hour.toString().padLeft(2,'0')}:${dt.minute.toString().padLeft(2,'0')}';

  static String _riskDesc(String level) {
    switch (level) {
      case 'critical': return 'Objeto em nível CRÍTICO. Colisão com satélites ativos altamente provável sem manobra evasiva imediata. Notificação enviada às agências espaciais.';
      case 'high':     return 'Objeto de ALTO risco. Trajetória em zona de conflito com infraestrutura ativa. Probabilidade de colisão acima de 1:1000. Monitoramento contínuo recomendado.';
      case 'medium':   return 'Objeto em risco MÉDIO. Sem ameaça imediata identificada, porém dentro do cinturão de debris mais denso (LEO 500–900 km). Revisão a cada 24 horas.';
      default:         return 'Objeto de BAIXO risco. Trajetória estável sem previsão de interseção com objetos ativos nos próximos 30 dias. Monitoramento de rotina.';
    }
  }
}
