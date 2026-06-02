import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const _members = [
    {'name': 'Felipe Mion de Andrade', 'rm': 'RM 553715'},
    {'name': 'Enzo Croquer',           'rm': 'RM 553213'},
    {'name': 'Samuel Guilherme Monte', 'rm': 'RM 554154'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre o Projeto', style: TextStyle(fontWeight: FontWeight.bold))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: Column(children: [
            Container(width: 88, height: 88,
              decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFFFF6B35).withOpacity(0.12), border: Border.all(color: const Color(0xFFFF6B35).withOpacity(0.4), width: 2)),
              child: const Icon(Icons.satellite_alt_rounded, color: Color(0xFFFF6B35), size: 44)),
            const SizedBox(height: 14),
            const Text('SPACE CONNECT', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 3, color: Colors.white)),
            const SizedBox(height: 4),
            Text('Global Solution FIAP 2026', style: TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.45))),
          ])),
          const SizedBox(height: 32),

          _sec('Arquitetura'),
          const SizedBox(height: 10),
          _card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _archRow('Model',      'data/models/         — dados puros'),
            _archRow('Repository', 'data/repositories/   — API + cache'),
            _archRow('ViewModel',  'viewmodels/          — lógica + estado'),
            _archRow('View',       'views/               — só UI (Consumer)'),
          ])),

          const SizedBox(height: 24),
          _sec('API & Persistência'),
          const SizedBox(height: 10),
          _card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _techRow(Icons.cloud_rounded,        'NASA DONKI API',       'Eventos espaciais reais (Solar Flares, CME)'),
            const SizedBox(height: 10),
            _techRow(Icons.storage_rounded,      'SharedPreferences',    'Favoritos, cache offline e configurações'),
            const SizedBox(height: 10),
            _techRow(Icons.sync_rounded,         'Offline-first',        'Cache de 15min com fallback para dados mock'),
          ])),

          const SizedBox(height: 24),
          _sec('ODS Alinhados'),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _ods('9',  'Indústria, Inovação e Infraestrutura', const Color(0xFFFF6B35))),
            const SizedBox(width: 12),
            Expanded(child: _ods('13', 'Ação Contra a Mudança do Clima',       const Color(0xFF4ECDC4))),
          ]),

          const SizedBox(height: 24),
          _sec('Integrantes do Grupo'),
          const SizedBox(height: 10),
          ..._members.map((m) => _MemberCard(name: m['name']!, rm: m['rm']!)),

          const SizedBox(height: 16),
          Center(child: Text('Prof. Carlos Adão — FIAP 2026', style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.3)))),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }

  static Widget _sec(String t) => Text(t.toUpperCase(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFFF6B35), letterSpacing: 1.5));

  static Widget _card({required Widget child}) => Container(width: double.infinity, padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF111827), borderRadius: BorderRadius.circular(14)), child: child);

  static Widget _archRow(String layer, String desc) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(children: [
      Container(width: 80, child: Text(layer, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFFFF6B35)))),
      Expanded(child: Text(desc, style: const TextStyle(fontSize: 12, color: Colors.white60, fontFamily: 'monospace'))),
    ]),
  );

  static Widget _techRow(IconData icon, String title, String desc) => Row(children: [
    Icon(icon, color: const Color(0xFF4ECDC4), size: 20),
    const SizedBox(width: 12),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white)),
      Text(desc,  style: const TextStyle(fontSize: 12, color: Colors.white54)),
    ])),
  ]);

  static Widget _ods(String n, String label, Color color) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(14), border: Border.all(color: color.withOpacity(0.3))),
    child: Column(children: [
      Text('ODS $n', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
      const SizedBox(height: 6),
      Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Colors.white60)),
    ]),
  );
}

class _MemberCard extends StatelessWidget {
  final String name, rm;
  const _MemberCard({required this.name, required this.rm});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    decoration: BoxDecoration(color: const Color(0xFF111827), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
    child: Row(children: [
      Container(width: 40, height: 40, decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFFFF6B35).withOpacity(0.12)), child: const Icon(Icons.person_rounded, color: Color(0xFFFF6B35), size: 20)),
      const SizedBox(width: 14),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
        const SizedBox(height: 2),
        Text(rm, style: const TextStyle(fontSize: 12, color: Color(0xFFFF6B35))),
      ]),
    ]),
  );
}
