import 'package:flutter/material.dart';
import '../../shared/components/cards/app_card.dart';

class DashboardSummaryWidget extends StatelessWidget {
  final double income;
  final double expense;

  const DashboardSummaryWidget({required this.income, required this.expense});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: [
              Text('Income'),
              Text('R $income'),
            ],
          ),
          Column(
            children: [
              Text('Expense'),
              Text('R $expense'),
            ],
          ),
        ],
      ),
    );
  }
}
