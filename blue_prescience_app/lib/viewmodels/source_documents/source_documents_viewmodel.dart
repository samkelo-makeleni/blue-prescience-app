import 'package:flutter/material.dart';
import '../../data/models/source_document.dart';
import '../../data/services/document_service.dart';

class SourceDocumentsViewModel extends ChangeNotifier {
  final DocumentService service;

  List<SourceDocument> documents = [];
  bool loading = false;

  SourceDocumentsViewModel(this.service) {
    loadDocuments();
  }

  Future<void> loadDocuments() async {
    loading = true;
    notifyListeners();
    documents = await service.fetchDocuments();
    loading = false;
    notifyListeners();
  }

  Future<void> reconcile(SourceDocument document) async {
    final success = await service.reconcileDocument(document.id);
    if (success) {
      documents = documents.map((item) {
        return item.id == document.id ? SourceDocument(
          id: item.id,
          type: item.type,
          fileUrl: item.fileUrl,
          uploadedAt: item.uploadedAt,
          reconciled: true,
        ) : item;
      }).toList();
      notifyListeners();
    }
  }
}
