import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/network/http_client.dart';
import '../../data/local/local_storage.dart';
import '../../data/repositories/api_repository.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/financial_repository.dart';
import '../../data/repositories/audit_repository.dart';
import '../../viewmodels/dashboard/dashboard_viewmodel.dart';
import '../../viewmodels/audit/audit_viewmodel.dart';
import '../../viewmodels/consulting/consulting_viewmodel.dart';
import '../../viewmodels/financial/financial_viewmodel.dart';
import '../../viewmodels/compliance/compliance_viewmodel.dart';
import '../../viewmodels/support/support_viewmodel.dart';
import '../../viewmodels/source_documents/source_documents_viewmodel.dart';
import '../../viewmodels/assets/assets_viewmodel.dart';
import '../../viewmodels/variance/variance_viewmodel.dart';
import '../../viewmodels/remedial/remedial_viewmodel.dart';
import '../../viewmodels/notifications/notifications_viewmodel.dart';
import '../../data/services/api_service.dart';
import '../../data/services/financial_service.dart';
import '../../data/services/audit_service.dart';
import '../../data/services/ai_consulting_service.dart';
import '../../data/services/document_service.dart';
import '../../data/services/asset_service.dart';
import '../../data/services/variance_service.dart';
import '../../data/services/remedial_service.dart';
import '../../data/services/notification_service.dart';

class ProviderSetup extends StatelessWidget {
  final Widget child;
  const ProviderSetup({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    // initialize LocalStorage asynchronously is not possible here; callers should
    // ensure LocalStorage.getInstance() is awaited before running the app in production.
    final httpClient = HttpClient(baseUrl: 'https://api.example.com');
    final apiRepo = ApiRepository(httpClient);
    final apiService = ApiService();
    final financialService = FinancialService(apiService);
    final auditService = AuditService(apiService);
    final documentService = DocumentService(apiService);
    final assetService = AssetService(apiService);
    final varianceService = VarianceService(apiService);
    final remedialService = RemedialService(apiService);
    final notificationService = NotificationService(apiService);

    return MultiProvider(
      providers: [
        Provider<HttpClient>.value(value: httpClient),
        Provider<ApiRepository>.value(value: apiRepo),
        Provider<ApiService>.value(value: apiService),
        Provider<FinancialService>.value(value: financialService),
        Provider<AuditService>.value(value: auditService),
        Provider<DocumentService>.value(value: documentService),
        Provider<AssetService>.value(value: assetService),
        Provider<VarianceService>.value(value: varianceService),
        Provider<RemedialService>.value(value: remedialService),
        Provider<NotificationService>.value(value: notificationService),
        Provider<FinancialRepository>(create: (_) => FinancialRepository(financialService)),
        Provider<AuditRepository>(create: (_) => AuditRepository(auditService)),
        Provider<AuthRepository>(create: (_) => AuthRepository(apiRepo, LocalStorageFake.instance)),
        ChangeNotifierProvider(create: (ctx) => DashboardViewModel()),
        ChangeNotifierProvider(create: (ctx) => AuditViewModel(repository: ctx.read<AuditRepository>())),
        ChangeNotifierProvider(create: (_) => ConsultingViewModel(AIConsultingService())),
        ChangeNotifierProvider(create: (ctx) => FinancialViewModel(repository: ctx.read<FinancialRepository>())),
        ChangeNotifierProvider(create: (_) => ComplianceViewModel()),
        ChangeNotifierProvider(create: (_) => SupportViewModel()),
        ChangeNotifierProvider(create: (ctx) => SourceDocumentsViewModel(ctx.read<DocumentService>())),
        ChangeNotifierProvider(create: (ctx) => AssetsViewModel(ctx.read<AssetService>())),
        ChangeNotifierProvider(create: (ctx) => VarianceViewModel(ctx.read<VarianceService>())),
        ChangeNotifierProvider(create: (ctx) => RemedialViewModel(ctx.read<RemedialService>())),
        ChangeNotifierProvider(create: (ctx) => NotificationsViewModel(ctx.read<NotificationService>())),
      ],
      child: child,
    );
  }
}

