import 'package:flutter/material.dart';
import '../../shared/components/cards/app_card.dart';

class FinancialHealthWidget extends StatelessWidget {
  final double score;

  const FinancialHealthWidget({required this.score});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Financial Health Score'),
          SizedBox(height: 10),
          LinearProgressIndicator(value: score / 100),
          SizedBox(height: 8),
          Text('${score.toStringAsFixed(1)}%'),
        ],
      ),
    );
  }
}
