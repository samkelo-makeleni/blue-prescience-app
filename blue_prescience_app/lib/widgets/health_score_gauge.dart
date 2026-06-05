import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class HealthScoreGauge extends StatelessWidget {
  final double score;
  HealthScoreGauge({required this.score});

  @override
  Widget build(BuildContext context) {
    final pct = (score.clamp(0, 100)) / 100;
    Color color = pct > 0.8
        ? AppColors.success
        : (pct > 0.6 ? AppColors.warning : AppColors.danger);

    return Row(
      children: [
        SizedBox(
          width: 80,
          height: 80,
          child: Stack(
            children: [
              Center(child: CircularProgressIndicator(value: pct, color: color, strokeWidth: 8)),
              Center(child: Text('${score.toStringAsFixed(0)}%', style: TextStyle(fontWeight: FontWeight.bold))),
            ],
          ),
        ),
        SizedBox(width: 12),
        Expanded(child: Text('Audit Readiness', style: TextStyle(fontSize: 16))),
      ],
    );
  }
}
