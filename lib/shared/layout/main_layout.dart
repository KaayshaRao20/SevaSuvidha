import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const AppSidebar(),
          Expanded(
            child: child,
          ),
        ],
      ),
    );
  }
}

class AppSidebar extends StatelessWidget {
  const AppSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final String currentRoute = GoRouterState.of(context).uri.path;

    return Container(
      width: 250,
      color: Colors.white,
      child: Column(
        children: [
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'MP Intelligence',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(height: 32),
          _NavItem(
            title: 'Dashboard',
            icon: Icons.dashboard_outlined,
            route: '/dashboard',
            isSelected: currentRoute == '/dashboard',
          ),
          _NavItem(
            title: 'Development Themes',
            icon: Icons.category_outlined,
            route: '/themes',
            isSelected: currentRoute == '/themes',
          ),
          _NavItem(
            title: 'Map Overview',
            icon: Icons.map_outlined,
            route: '/map',
            isSelected: currentRoute == '/map',
          ),
          _NavItem(
            title: 'AI Recommendations',
            icon: Icons.lightbulb_outline,
            route: '/recommendations',
            isSelected: currentRoute == '/recommendations',
          ),
          _NavItem(
            title: 'Analytics',
            icon: Icons.analytics_outlined,
            route: '/analytics',
            isSelected: currentRoute == '/analytics',
          ),
          _NavItem(
            title: 'Reports',
            icon: Icons.picture_as_pdf_outlined,
            route: '/reports',
            isSelected: currentRoute == '/reports',
          ),
          _NavItem(
            title: 'Settings',
            icon: Icons.settings_outlined,
            route: '/settings',
            isSelected: currentRoute == '/settings',
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final String route;
  final bool isSelected;

  const _NavItem({
    required this.title,
    required this.icon,
    required this.route,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? theme.colorScheme.primary : Colors.grey[600],
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: isSelected ? theme.colorScheme.primary : Colors.grey[800],
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedTileColor: theme.colorScheme.primary.withValues(alpha: 0.1),
      onTap: () {
        context.go(route);
      },
    );
  }
}
