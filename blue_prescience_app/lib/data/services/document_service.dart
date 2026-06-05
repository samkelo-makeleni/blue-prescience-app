import 'api_service.dart';
import '../models/source_document.dart';

class DocumentService {
  final ApiService api;

  DocumentService(this.api);

  Future<List<SourceDocument>> fetchDocuments() async {
    final response = await api.get('/source-documents');
    if (response['ok'] == true) {
      return (response['data'] as List)
          .map((item) => SourceDocument.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    return [];
  }

  Future<bool> uploadDocument(SourceDocument document) async {
    final response = await api.post('/source-documents', document.toJson());
    return response['ok'] == true;
  }

  Future<bool> reconcileDocument(String documentId) async {
    final response = await api.post('/source-documents/reconcile', {'id': documentId});
    return response['ok'] == true;
  }
}
