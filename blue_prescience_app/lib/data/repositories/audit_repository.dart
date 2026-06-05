import '../models/audit_query.dart';
import '../services/audit_service.dart';

class AuditRepository {
  final AuditService service;

  AuditRepository(this.service);

  Future<List<AuditQuery>> fetchQueries() async {
    final data = await service.getQueries();
    return data
        .map((item) => AuditQuery.fromJson(Map<String, dynamic>.from(item as Map)))
        .toList();
  }
}
