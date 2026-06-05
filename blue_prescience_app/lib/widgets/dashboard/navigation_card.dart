import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class DashboardNavigationCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String route;

  const DashboardNavigationCard({required this.icon, required this.title, required this.subtitle, required this.route, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}
