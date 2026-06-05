import 'package:flutter/material.dart';
import '../../shared/components/cards/app_card.dart';
import '../../shared/components/indicators/status_chip.dart';
import '../../data/models/audit_query.dart';

class AuditQueryTile extends StatelessWidget {
  final AuditQuery query;

  const AuditQueryTile({required this.query});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: ListTile(
        title: Text(query.title),
        subtitle: Text('Deadline: ${query.deadline.toLocal()}'),
        trailing: StatusChip(
          label: query.status,
          color: query.status == 'Resolved' ? Colors.green : Colors.orange,
        ),
      ),
    );
  }
}
