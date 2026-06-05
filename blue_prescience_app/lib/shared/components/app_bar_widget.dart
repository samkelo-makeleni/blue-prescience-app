import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import 'app_logo.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const AppBarWidget({required this.title, super.key});

  static const List<String> _navTitles = [
    'Home',
    'About Us',
    'Services',
    'Evaluate',
    'Contact Us',
  ];

  static const List<String> _navRoutes = [
    '/',
    '/about',
    '/services',
    '/evaluate',
    '/contact',
  ];

  void _navigate(BuildContext context, int index) {
    final route = _navRoutes[index];
    if (route == '/') {
      Navigator.pushReplacementNamed(context, route);
      return;
    }
    Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final showTextButtons = screenWidth > 1100;

    return AppBar(
      title: Text(
        title,
        style: const TextStyle(
          letterSpacing: 0.8,
          fontWeight: FontWeight.w700,
          fontSize: 20,
        ),
      ),
      centerTitle: true,
      elevation: 4,
      toolbarHeight: 82,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      leading: const Padding(
        padding: EdgeInsets.only(left: 16),
        child: AppLogo(size: 36),
      ),
      titleSpacing: 8,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
      ),
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.primaryLight],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
        ),
      ),
      actions: [
        if (showTextButtons)
          Row(
            children: _navTitles.asMap().entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                  ),
                  onPressed: () => _navigate(context, entry.key),
                  child: Text(entry.value),
                ),
              );
            }).toList(),
          )
        else
          PopupMenuButton<int>(
            icon: const Icon(Icons.menu, color: Colors.white),
            onSelected: (index) => _navigate(context, index),
            itemBuilder: (context) => _navTitles
                .asMap()
                .entries
                .map((entry) => PopupMenuItem<int>(
                      value: entry.key,
                      child: Text(entry.value),
                    ))
                .toList(),
          )
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
