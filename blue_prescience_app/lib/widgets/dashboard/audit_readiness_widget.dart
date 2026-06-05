import 'package:flutter/material.dart';
import '../../shared/components/cards/app_card.dart';

class AuditReadinessWidget extends StatelessWidget {
  final double readiness;

  const AuditReadinessWidget({required this.readiness});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Text('Audit Readiness'),
          SizedBox(height: 10),
          CircularProgressIndicator(value: readiness / 100),
          SizedBox(height: 8),
          Text('${readiness.toStringAsFixed(1)}%'),
        ],
      ),
    );
  }
}
