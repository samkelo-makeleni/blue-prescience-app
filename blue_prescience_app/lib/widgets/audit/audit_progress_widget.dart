import 'package:flutter/material.dart';
import '../../shared/components/cards/app_card.dart';

class AuditProgressWidget extends StatelessWidget {
  final double progress;

  const AuditProgressWidget({required this.progress});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Text('Audit Completion'),
          LinearProgressIndicator(value: progress / 100),
          SizedBox(height: 8),
          Text('${progress.toInt()}%'),
        ],
      ),
    );
  }
}
