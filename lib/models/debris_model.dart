import 'package:flutter/material.dart';

class DebrisItem {
  final String id;
  final String name;
  final double altitude;
  final double velocity;
  final double size;
  final String riskLevel;
  final String origin;
  final DateTime detectedAt;

  const DebrisItem({
    required this.id,
    required this.name,
    required this.altitude,
    required this.velocity,
    required this.size,
    required this.riskLevel,
    required this.origin,
    required this.detectedAt,
  });

  Color get riskColor {
    switch (riskLevel) {
      case 'critical': return const Color(0xFFFF3B30);
      case 'high':     return const Color(0xFFFF9500);
      case 'medium':   return const Color(0xFFFFCC00);
      default:         return const Color(0xFF34C759);
    }
  }

  String get riskLabel {
    switch (riskLevel) {
      case 'critical': return 'CRÍTICO';
      case 'high':     return 'ALTO';
      case 'medium':   return 'MÉDIO';
      default:         return 'BAIXO';
    }
  }

  IconData get riskIcon {
    switch (riskLevel) {
      case 'critical': return Icons.dangerous_rounded;
      case 'high':     return Icons.warning_rounded;
      case 'medium':   return Icons.info_rounded;
      default:         return Icons.check_circle_rounded;
    }
  }
}
