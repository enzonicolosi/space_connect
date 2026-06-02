import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/debris_model.dart';
import '../../viewmodels/favorites_viewmodel.dart';
import 'risk_badge.dart';

class DebrisCard extends StatelessWidget {
  final DebrisModel debris;
  final VoidCallback? onTap;
  const DebrisCard({super.key, required this.debris, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(
                width: 42, height: 42,
                decoration: BoxDecoration(
                  color: debris.riskColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: debris.riskColor.withOpacity(0.3)),
                ),
                child: Icon(Icons.satellite_alt_rounded, color: debris.riskColor, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(debris.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white), maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(debris.origin, style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.5)), maxLines: 1, overflow: TextOverflow.ellipsis),
              ])),
              // Botão favorito
              Consumer<FavoritesViewModel>(
                builder: (_, vm, __) => IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    vm.isFavorite(debris.id) ? Icons.star_rounded : Icons.star_border_rounded,
                    color: vm.isFavorite(debris.id) ? const Color(0xFFFFCC00) : Colors.white38,
                    size: 22,
                  ),
                  onPressed: () => vm.toggleFavorite(debris),
                ),
              ),
              const SizedBox(width: 4),
              RiskBadge(debris: debris),
            ]),
            const SizedBox(height: 12),
            const Divider(color: Colors.white12, height: 1),
            const SizedBox(height: 12),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              _Info(icon: Icons.height_rounded,    label: 'Altitude',   value: '${debris.altitude.toStringAsFixed(1)} km'),
              _Info(icon: Icons.speed_rounded,      label: 'Velocidade', value: '${debris.velocity.toStringAsFixed(1)} km/s'),
              _Info(icon: Icons.straighten_rounded, label: 'Tamanho',    value: '${debris.size.toStringAsFixed(2)} m'),
            ]),
          ]),
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final IconData icon;
  final String label, value;
  const _Info({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Icon(icon, size: 12, color: Colors.white38),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.white38)),
      ]),
      const SizedBox(height: 2),
      Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
    ]);
  }
}
