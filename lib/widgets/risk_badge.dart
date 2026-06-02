import 'package:flutter/material.dart';
import '../models/debris_model.dart';

class RiskBadge extends StatelessWidget {
  final DebrisItem debris;
  final bool large;
  const RiskBadge({super.key, required this.debris, this.large = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: large ? 12 : 8, vertical: large ? 6 : 4),
      decoration: BoxDecoration(
        color: debris.riskColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: debris.riskColor.withOpacity(0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(debris.riskIcon, color: debris.riskColor, size: large ? 16 : 12),
          const SizedBox(width: 4),
          Text(
            debris.riskLabel,
            style: TextStyle(color: debris.riskColor, fontSize: large ? 13 : 11, fontWeight: FontWeight.bold, letterSpacing: 0.5),
          ),
        ],
      ),
    );
  }
}
