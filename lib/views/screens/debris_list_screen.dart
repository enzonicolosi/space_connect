import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/debris_viewmodel.dart';
import '../widgets/debris_card.dart';
import 'debris_detail_screen.dart';

class DebrisListScreen extends StatelessWidget {
  const DebrisListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Debris Espaciais', style: TextStyle(fontWeight: FontWeight.bold))),
      body: Consumer<DebrisViewModel>(
        builder: (_, vm, __) => Column(children: [
          // Filtros
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(children: [
              _Chip(label: 'Todos',   value: 'all',      color: Colors.white,            vm: vm),
              _Chip(label: 'Crítico', value: 'critical', color: const Color(0xFFFF3B30), vm: vm),
              _Chip(label: 'Alto',    value: 'high',     color: const Color(0xFFFF9500), vm: vm),
              _Chip(label: 'Médio',   value: 'medium',   color: const Color(0xFFFFCC00), vm: vm),
              _Chip(label: 'Baixo',   value: 'low',      color: const Color(0xFF34C759), vm: vm),
            ]),
          ),
          Expanded(
            child: vm.state == ViewState.loading
                ? const Center(child: CircularProgressIndicator(color: Color(0xFFFF6B35)))
                : vm.debrisList.isEmpty
                    ? const Center(child: Text('Nenhum debris encontrado', style: TextStyle(color: Colors.white54)))
                    : ListView.builder(
                        itemCount: vm.debrisList.length,
                        itemBuilder: (ctx, i) {
                          final d = vm.debrisList[i];
                          return DebrisCard(debris: d, onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => DebrisDetailScreen(debris: d))));
                        },
                      ),
          ),
        ]),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label, value; final Color color; final DebrisViewModel vm;
  const _Chip({required this.label, required this.value, required this.color, required this.vm});

  @override
  Widget build(BuildContext context) {
    final selected = vm.filterRisk == value;
    return GestureDetector(
      onTap: () => vm.setFilter(value),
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
