import 'package:flutter/material.dart';
import '../../shared/components/cards/app_card.dart';

class FinancialTrendWidget extends StatelessWidget {
  final List<double> values;

  const FinancialTrendWidget({required this.values});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Text('Financial Trend'),
          SizedBox(height: 10),
          Text('Data points: ${values.length}'),
        ],
      ),
    );
  }
}
