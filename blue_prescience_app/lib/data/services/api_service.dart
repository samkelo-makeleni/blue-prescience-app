// Simple placeholder ApiService. Replace with a real HTTP or Firebase integration later.
class ApiService {
  Future<dynamic> get(String endpoint) async {
    await Future.delayed(Duration(milliseconds: 300));

    if (endpoint == '/financial-reports') {
      return {
        'ok': true,
        'data': [
          {
            'id': 'fr-001',
            'income': 1585000.00,
            'expenditure': 1123000.00,
            'period': '2026-04-01T00:00:00.000Z',
          },
          {
            'id': 'fr-002',
            'income': 1720000.00,
            'expenditure': 980000.00,
            'period': '2026-05-01T00:00:00.000Z',
          },
        ],
      };
    }

    if (endpoint == '/audit/queries') {
      return {
        'ok': true,
        'data': [
          {
            'id': 'aq-001',
            'title': 'Reconcile textbook purchase receipts',
            'severity': 'High',
            'status': 'Open',
            'deadline': '2026-06-15T00:00:00.000Z',
          },
          {
            'id': 'aq-002',
            'title': 'Validate payroll source documents',
            'severity': 'Medium',
            'status': 'In Progress',
            'deadline': '2026-06-22T00:00:00.000Z',
          },
        ],
      };
    }

    if (endpoint == '/source-documents') {
      return {
        'ok': true,
        'data': [
          {
            'id': 'sd-001',
            'type': 'Invoice',
            'fileUrl': 'https://example.com/documents/invoice1.pdf',
            'uploadedAt': '2026-05-28T10:00:00.000Z',
            'reconciled': false,
          },
          {
            'id': 'sd-002',
            'type': 'Payroll',
            'fileUrl': 'https://example.com/documents/payroll1.pdf',
            'uploadedAt': '2026-05-25T08:30:00.000Z',
            'reconciled': true,
          },
        ],
      };
    }

    if (endpoint == '/assets') {
      return {
        'ok': true,
        'data': [
          {
            'id': 'asset-001',
            'name': 'Textbook inventory',
            'category': 'Assets',
            'value': 54000.00,
            'isLiability': false,
            'recordedAt': '2026-05-01T00:00:00.000Z',
          },
          {
            'id': 'asset-002',
            'name': 'Payroll advance',
            'category': 'Liabilities',
            'value': 12000.00,
            'isLiability': true,
            'recordedAt': '2026-05-15T00:00:00.000Z',
          },
        ],
      };
    }

    if (endpoint == '/variance/benchmarks') {
      return {
        'ok': true,
        'data': [
          {
            'metric': 'Income Growth',
            'institutionValue': 8.4,
            'benchmarkValue': 6.0,
            'trend': 'Above benchmark',
          },
          {
            'metric': 'Expense Ratio',
            'institutionValue': 65.0,
            'benchmarkValue': 60.0,
            'trend': 'Needs attention',
          },
        ],
      };
    }

    if (endpoint == '/remedial-actions') {
      return {
        'ok': true,
        'data': [
          {
            'id': 'ra-001',
            'title': 'Document version control process',
            'department': 'Finance',
            'assignedTo': 'Samuel O.',
            'status': 'In Progress',
            'progress': 45,
            'dueDate': '2026-07-01T00:00:00.000Z',
          },
          {
            'id': 'ra-002',
            'title': 'Staff accountability dashboard',
            'department': 'Operations',
            'assignedTo': 'Maya K.',
            'status': 'Open',
            'progress': 10,
            'dueDate': '2026-07-15T00:00:00.000Z',
          },
        ],
      };
    }

    if (endpoint == '/notifications') {
      return {
        'ok': true,
        'data': [
          {
            'id': 'n-001',
            'title': 'Audit readiness updated',
            'body': 'Your readiness score improved to 82%.',
            'receivedAt': '2026-05-31T14:30:00.000Z',
            'read': false,
            'category': 'Audit',
          },
          {
            'id': 'n-002',
            'title': 'New consulting reply',
            'body': 'A consultant has responded to your latest question.',
            'receivedAt': '2026-05-30T09:45:00.000Z',
            'read': true,
            'category': 'Consulting',
          },
        ],
      };
    }

    return {'ok': false, 'data': []};
  }

  Future<dynamic> post(String endpoint, dynamic data) async {
    await Future.delayed(Duration(milliseconds: 300));

    if (endpoint == '/consulting/chat') {
      return {
        'ok': true,
        'response': 'This is a placeholder answer generated from your question: ${data['question']}',
      };
    }

    if (endpoint == '/auth/signin') {
      return {
        'ok': true,
        'token': 'fake-jwt-token',
      };
    }

    if (endpoint == '/source-documents' || endpoint == '/assets' || endpoint == '/remedial-actions/update' || endpoint == '/notifications/read' || endpoint == '/source-documents/reconcile') {
      return {'ok': true};
    }

    return {'ok': false};
  }
}
