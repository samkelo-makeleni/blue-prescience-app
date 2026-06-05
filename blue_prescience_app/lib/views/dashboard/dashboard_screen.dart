import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../viewmodels/dashboard/dashboard_viewmodel.dart';
import '../../shared/components/app_bar_widget.dart';
import '../../widgets/dashboard/hero_feature_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Provider.of<DashboardViewModel>(context);

    return Container(
      color: AppColors.background,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(0, 14, 0, 0),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromRGBO(31, 59, 83, 0.16),
                    blurRadius: 22,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: const _HeroSection(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _SectionLabel(
                  eyebrow: 'Key services',
                  title: 'Built for school finance teams',
                ),
                const SizedBox(height: 14),
                _ServiceGrid(width: MediaQuery.of(context).size.width),
                const SizedBox(height: 26),
                const _AboutCard(),
                const SizedBox(height: 26),
                const _SectionLabel(eyebrow: 'Workspace', title: 'Quick links'),
                const SizedBox(height: 14),
                const _QuickLinks(),
              ],
            ),
          ),
          const SizedBox(height: 28),
        ],
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 760;
        final heroCopy = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _PillLabel(text: 'Financial governance • Audit readiness'),
            const SizedBox(height: 18),
            Text(
              'Financial clarity for schools',
              style: TextStyle(
                color: Colors.white,
                fontSize: constraints.maxWidth < 390 ? 28 : 34,
                fontWeight: FontWeight.w800,
                height: 1.08,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Bridge compliance, operations, and advisory support with clean reporting, practical workflows, and real-time financial insight.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
                height: 1.55,
              ),
            ),
            const SizedBox(height: 22),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pushNamed(context, '/evaluate'),
                    icon: const Icon(Icons.assessment_outlined),
                    label: const Text('Evaluate readiness'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.primary,
                      elevation: 0,
                    ),
                  ),
                ),
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pushNamed(context, '/contact'),
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Talk to us'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white54),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );

        final highlights = _HeroHighlights(
          isCompact: constraints.maxWidth < 390,
        );

        if (isWide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(flex: 5, child: heroCopy),
              const SizedBox(width: 28),
              Expanded(
                flex: 4,
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(255, 255, 255, 0.1),
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(
                      color: const Color.fromRGBO(255, 255, 255, 0.16),
                    ),
                  ),
                  child: highlights,
                ),
              ),
            ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [heroCopy, const SizedBox(height: 24), highlights],
        );
      },
    );
  }
}

class _ServiceGrid extends StatelessWidget {
  final double width;

  const _ServiceGrid({required this.width});

  @override
  Widget build(BuildContext context) {
    final columns = width > 900 ? 3 : 1;
    final services = const [
      _ServiceItem(
        icon: Icons.query_stats,
        title: 'Financial reporting',
        body:
            'Track income, expenditure, budgets, and variances in one clean view.',
        route: '/financial',
      ),
      _ServiceItem(
        icon: Icons.verified_outlined,
        title: 'Compliance checks',
        body:
            'Review audit readiness and spot issues before they become risks.',
        route: '/compliance',
      ),
      _ServiceItem(
        icon: Icons.description_outlined,
        title: 'Source documents',
        body:
            'Upload, reconcile, and organize receipts, invoices, and payroll records.',
        route: '/documents',
      ),
    ];

    if (columns == 1) {
      return Column(
        children: services
            .map(
              (service) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: service,
              ),
            )
            .toList(),
      );
    }

    return GridView.builder(
      itemCount: services.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        mainAxisExtent: 210,
      ),
      itemBuilder: (context, index) => services[index],
    );
  }
}

class _ServiceItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final String route;

  const _ServiceItem({
    required this.icon,
    required this.title,
    required this.body,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color.fromRGBO(10, 77, 104, 0.08)),
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(31, 59, 83, 0.08),
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color.fromRGBO(10, 77, 104, 0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppColors.primary, size: 25),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroHighlights extends StatelessWidget {
  final bool isCompact;

  const _HeroHighlights({required this.isCompact});

  @override
  Widget build(BuildContext context) {
    final cards = [
      HeroFeatureCard(
        title: 'Financial Health',
        icon: Icons.show_chart,
        width: isCompact ? 136 : 160,
      ),
      HeroFeatureCard(
        title: 'Audit Readiness',
        icon: Icons.check_circle_outline,
        width: isCompact ? 136 : 160,
      ),
      HeroFeatureCard(
        title: 'Consulting',
        icon: Icons.support_agent,
        width: isCompact ? 136 : 160,
      ),
    ];

    return Wrap(spacing: 12, runSpacing: 12, children: cards);
  }
}

class _AboutCard extends StatelessWidget {
  const _AboutCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color.fromRGBO(10, 77, 104, 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionLabel(
            eyebrow: 'Who we are',
            title: 'Governance support with practical financial depth',
          ),
          const SizedBox(height: 12),
          const Text(
            'Blue Prescience partners with schools seeking clean, developmental governance through financial systems design, analytics, and financial forensics.',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 15,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _InfoChip(icon: Icons.person_outline, label: 'Advisory partner'),
              _InfoChip(
                icon: Icons.analytics_outlined,
                label: 'Financial analytics',
              ),
              _InfoChip(
                icon: Icons.fact_check_outlined,
                label: 'Audit workflow',
              ),
              _InfoChip(
                icon: Icons.wallet_travel_outlined,
                label: 'Systems design',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickLinks extends StatelessWidget {
  const _QuickLinks();

  @override
  Widget build(BuildContext context) {
    const links = [
      _QuickLinkData(
        Icons.show_chart,
        'Financial Reporting',
        'Income, expenditure and variance data',
        '/financial',
      ),
      _QuickLinkData(
        Icons.check_circle_outline,
        'Compliance',
        'Audit readiness and compliance issues',
        '/compliance',
      ),
      _QuickLinkData(
        Icons.account_balance_wallet,
        'Assets & Liabilities',
        'Asset registry and accountability status',
        '/assets',
      ),
      _QuickLinkData(
        Icons.task_alt,
        'Remedial Actions',
        'Post-audit corrective workflows',
        '/remedial',
      ),
      _QuickLinkData(
        Icons.support_agent,
        'Consulting Chat',
        'Escalate complex cases to consultants',
        '/consulting',
      ),
    ];

    return Column(
      children: links.map((link) => _QuickLinkTile(link: link)).toList(),
    );
  }
}

class _QuickLinkTile extends StatelessWidget {
  final _QuickLinkData link;

  const _QuickLinkTile({required this.link});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(31, 59, 83, 0.06),
            blurRadius: 14,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: ListTile(
        minVerticalPadding: 16,
        leading: CircleAvatar(
          radius: 22,
          backgroundColor: const Color.fromRGBO(10, 77, 104, 0.1),
          child: Icon(link.icon, color: AppColors.primary),
        ),
        title: Text(
          link.title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(link.subtitle),
        trailing: const Icon(Icons.chevron_right, color: AppColors.primary),
        onTap: () => Navigator.pushNamed(context, link.route),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String eyebrow;
  final String title;

  const _SectionLabel({required this.eyebrow, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow.toUpperCase(),
          style: const TextStyle(
            color: AppColors.primaryLight,
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.4,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 25,
            fontWeight: FontWeight.w800,
            height: 1.12,
          ),
        ),
      ],
    );
  }
}

class _PillLabel extends StatelessWidget {
  final String text;

  const _PillLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(255, 255, 255, 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color.fromRGBO(255, 255, 255, 0.16)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(10, 77, 104, 0.08),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.primary, size: 17),
          const SizedBox(width: 7),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickLinkData {
  final IconData icon;
  final String title;
  final String subtitle;
  final String route;

  const _QuickLinkData(this.icon, this.title, this.subtitle, this.route);
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(title: 'Blue Prescience'),
      backgroundColor: AppColors.background,
      body: const DashboardScreen(),
    );
  }
}
