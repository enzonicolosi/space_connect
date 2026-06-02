import 'package:flutter/material.dart';

/// MODEL — representa um objeto/debris espacial.
/// Populado tanto pela API NASA quanto por dados mock.
class DebrisModel {
  final String id;
  final String name;
  final double altitude;   // km
  final double velocity;   // km/s
  final double size;       // metros
  final String riskLevel;  // 'low' | 'medium' | 'high' | 'critical'
  final String origin;
  final DateTime detectedAt;
  final String? sourceUrl; // link da fonte NASA

  const DebrisModel({
    required this.id,
    required this.name,
    required this.altitude,
    required this.velocity,
    required this.size,
    required this.riskLevel,
    required this.origin,
    required this.detectedAt,
    this.sourceUrl,
  });

  // ── Helpers de UI ─────────────────────────────────────────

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

  // ── Serialização ──────────────────────────────────────────

  factory DebrisModel.fromJson(Map<String, dynamic> json) {
    return DebrisModel(
      id:          json['id'] as String,
      name:        json['name'] as String,
      altitude:    (json['altitude'] as num).toDouble(),
      velocity:    (json['velocity'] as num).toDouble(),
      size:        (json['size'] as num).toDouble(),
      riskLevel:   json['risk_level'] as String,
      origin:      json['origin'] as String,
      detectedAt:  DateTime.parse(json['detected_at'] as String),
      sourceUrl:   json['source_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id':          id,
    'name':        name,
    'altitude':    altitude,
    'velocity':    velocity,
    'size':        size,
    'risk_level':  riskLevel,
    'origin':      origin,
    'detected_at': detectedAt.toIso8601String(),
    'source_url':  sourceUrl,
  };
}
