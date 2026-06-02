import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class RiskPieChart extends StatelessWidget {
  final Map<String, int> riskData;
  const RiskPieChart({super.key, required this.riskData});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 180,
          child: PieChart(PieChartData(
            sections: [
              PieChartSectionData(value: (riskData['critical'] ?? 0).toDouble(), color: const Color(0xFFFF3B30), title: '${riskData['critical']}', radius: 55, titleStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
              PieChartSectionData(value: (riskData['high']     ?? 0).toDouble(), color: const Color(0xFFFF9500), title: '${riskData['high']}',     radius: 55, titleStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
              PieChartSectionData(value: (riskData['medium']   ?? 0).toDouble(), color: const Color(0xFFFFCC00), title: '${riskData['medium']}',   radius: 55, titleStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black)),
              PieChartSectionData(value: (riskData['low']      ?? 0).toDouble(), color: const Color(0xFF34C759), title: '${riskData['low']}',      radius: 55, titleStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
            ],
            centerSpaceRadius: 40,
            sectionsSpace: 3,
          )),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _Leg(color: const Color(0xFFFF3B30), label: 'Crítico'),
            _Leg(color: const Color(0xFFFF9500), label: 'Alto'),
            _Leg(color: const Color(0xFFFFCC00), label: 'Médio'),
            _Leg(color: const Color(0xFF34C759), label: 'Baixo'),
          ],
        ),
      ],
    );
  }
}

class _Leg extends StatelessWidget {
  final Color color;
  final String label;
  const _Leg({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
      const SizedBox(width: 5),
      Text(label, style: const TextStyle(fontSize: 11, color: Colors.white70)),
    ]);
  }
}
