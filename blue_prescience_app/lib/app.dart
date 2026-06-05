import 'package:flutter/material.dart';
import 'core/providers/provider_setup.dart';
import 'views/dashboard/dashboard_screen.dart';
import 'views/financial_reporting/financial_screen.dart';
import 'views/compliance/compliance_screen.dart';
import 'views/support/support_screen.dart';
import 'views/consulting/consulting_screen.dart';
import 'views/source_documents/source_documents_screen.dart';
import 'views/assets/assets_registry_screen.dart';
import 'views/variance/variance_analysis_screen.dart';
import 'views/remedial/remedial_action_screen.dart';
import 'views/notifications/notifications_screen.dart';
import 'views/evaluate/evaluate_screen.dart';
import 'views/contact/contact_screen.dart';
import 'views/info/info_page.dart';
import 'core/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderSetup(
      child: MaterialApp(
        title: 'Blue Prescience',
        debugShowCheckedModeBanner: false,
        debugShowMaterialGrid: false,
        theme: AppTheme.lightTheme,
        home: const DashboardPage(),
        routes: {
          '/financial': (_) => FinancialScreen(),
          '/compliance': (_) => ComplianceScreen(),
          '/support': (_) => SupportScreen(),
          '/consulting': (_) => ConsultingScreen(),
          '/documents': (_) => SourceDocumentsScreen(),
          '/assets': (_) => AssetsRegistryScreen(),
          '/variance': (_) => VarianceAnalysisScreen(),
          '/remedial': (_) => RemedialActionScreen(),
          '/notifications': (_) => NotificationsScreen(),
          '/about': (_) => const InfoPage(
                title: 'About Us',
                description: 'Learn more about Blue Prescience, our mission, and how we support schools with financial governance and operational resilience.',
              ),
          '/evaluate': (_) => const EvaluatePage(),
          '/contact': (_) => const ContactPage(),
          '/services': (_) => const InfoPage(
                title: 'Services',
                description: 'Discover the advisory, reporting, and audit readiness services that help schools stay compliant and efficient.',
              ),
          '/news': (_) => const InfoPage(
                title: 'News',
                description: 'Stay informed with the latest updates, announcements, and industry insights from Blue Prescience.',
              ),
        },
      ),
    );
  }
}
