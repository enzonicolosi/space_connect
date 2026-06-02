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

          // Logo
          Center(child: Column(children: [
            Container(
              width: 88, height: 88,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFF6B35).withOpacity(0.12),
                border: Border.all(color: const Color(0xFFFF6B35).withOpacity(0.4), width: 2),
              ),
              child: const Icon(Icons.satellite_alt_rounded, color: Color(0xFFFF6B35), size: 44),
            ),
            const SizedBox(height: 14),
            const Text('SPACE CONNECT', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 3, color: Colors.white)),
            const SizedBox(height: 4),
            Text('Global Solution FIAP 2026', style: TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.45))),
          ])),

          const SizedBox(height: 32),
          _sec('Descrição'),
          const SizedBox(height: 10),
          _card(child: const Text(
            'O Space Connect é um aplicativo mobile desenvolvido em Flutter para monitoramento '
            'em tempo real de debris espaciais em órbita terrestre baixa (LEO). Classifica o nível '
            'de risco de cada fragmento e emite alertas quando objetos se aproximam de satélites '
            'operacionais, contribuindo para a sustentabilidade da exploração espacial.',
            style: TextStyle(fontSize: 14, color: Colors.white70, height: 1.65),
          )),

          const SizedBox(height: 24),
          _sec('ODS Alinhados'),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _ods('9',  'Indústria, Inovação e Infraestrutura', const Color(0xFFFF6B35))),
            const SizedBox(width: 12),
            Expanded(child: _ods('13', 'Ação Contra a Mudança do Clima',       const Color(0xFF4ECDC4))),
          ]),

          const SizedBox(height: 24),
          _sec('Tecnologias'),
          const SizedBox(height: 10),
          _card(child: Wrap(spacing: 8, runSpacing: 8, children: const [
            _Tech('Flutter 3.x'), _Tech('Dart 3.x'), _Tech('fl_chart'),
            _Tech('google_fonts'), _Tech('flutter_animate'), _Tech('http'),
          ])),

          const SizedBox(height: 28),
          _sec('Integrantes do Grupo'),
          const SizedBox(height: 10),
          ..._members.map((m) => _MemberCard(name: m['name']!, rm: m['rm']!)),

          const SizedBox(height: 16),
          Center(child: Text('Prof. Carlos Adão — FIAP 2026',
              style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.3)))),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }

  static Widget _sec(String t) => Text(t.toUpperCase(),
      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFFF6B35), letterSpacing: 1.5));

  static Widget _card({required Widget child}) => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF111827), borderRadius: BorderRadius.circular(14)),
      child: child);

  static Widget _ods(String n, String label, Color color) => Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(children: [
        Text('ODS $n', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 6),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Colors.white60)),
      ]));
}

class _MemberCard extends StatelessWidget {
  final String name, rm;
  const _MemberCard({required this.name, required this.rm});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFFFF6B35).withOpacity(0.12)),
          child: const Icon(Icons.person_rounded, color: Color(0xFFFF6B35), size: 20),
        ),
        const SizedBox(width: 14),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 2),
          Text(rm,   style: const TextStyle(fontSize: 12, color: Color(0xFFFF6B35))),
        ]),
      ]),
    );
  }
}

class _Tech extends StatelessWidget {
  final String label;
  const _Tech(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.06), borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.white12)),
      child: Text(label, style: const TextStyle(fontSize: 12, color: Colors.white70)),
    );
  }
}
