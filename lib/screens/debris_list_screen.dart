import 'package:flutter/material.dart';
import '../models/debris_model.dart';
import '../services/debris_service.dart';
import '../widgets/debris_card.dart';
import 'debris_detail_screen.dart';

class DebrisListScreen extends StatefulWidget {
  const DebrisListScreen({super.key});
  @override
  State<DebrisListScreen> createState() => _DebrisListScreenState();
}

class _DebrisListScreenState extends State<DebrisListScreen> {
  final _service = DebrisService();
  List<DebrisItem> _all = [], _filtered = [];
  String _filter = 'all';
  bool _loading = true;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    setState(() => _loading = true);
    final list = await _service.fetchDebrisList();
    setState(() { _all = list; _applyFilter(); _loading = false; });
  }

  void _applyFilter() {
    _filtered = _filter == 'all' ? List.from(_all) : _all.where((d) => d.riskLevel == _filter).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Debris Espaciais', style: TextStyle(fontWeight: FontWeight.bold))),
      body: Column(children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(children: [
            _Chip(label: 'Todos',   value: 'all',      selected: _filter == 'all',      color: Colors.white,              onTap: () => setState(() { _filter = 'all';      _applyFilter(); })),
            _Chip(label: 'Crítico', value: 'critical', selected: _filter == 'critical', color: const Color(0xFFFF3B30),   onTap: () => setState(() { _filter = 'critical'; _applyFilter(); })),
            _Chip(label: 'Alto',    value: 'high',     selected: _filter == 'high',     color: const Color(0xFFFF9500),   onTap: () => setState(() { _filter = 'high';     _applyFilter(); })),
            _Chip(label: 'Médio',   value: 'medium',   selected: _filter == 'medium',   color: const Color(0xFFFFCC00),   onTap: () => setState(() { _filter = 'medium';   _applyFilter(); })),
            _Chip(label: 'Baixo',   value: 'low',      selected: _filter == 'low',      color: const Color(0xFF34C759),   onTap: () => setState(() { _filter = 'low';      _applyFilter(); })),
          ]),
        ),
        Expanded(
          child: _loading
              ? const Center(child: CircularProgressIndicator(color: Color(0xFFFF6B35)))
              : _filtered.isEmpty
                  ? const Center(child: Text('Nenhum debris encontrado', style: TextStyle(color: Colors.white54)))
                  : ListView.builder(
                      itemCount: _filtered.length,
                      itemBuilder: (ctx, i) => DebrisCard(
                        debris: _filtered[i],
                        onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => DebrisDetailScreen(debris: _filtered[i]))),
                      ),
                    ),
        ),
      ]),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label, value;
  final bool selected;
  final Color color;
  final VoidCallback onTap;
  const _Chip({required this.label, required this.value, required this.selected, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? color.withOpacity(0.2) : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? color : Colors.white24),
        ),
        child: Text(label, style: TextStyle(color: selected ? color : Colors.white54, fontWeight: selected ? FontWeight.bold : FontWeight.normal, fontSize: 13)),
      ),
    );
  }
}
