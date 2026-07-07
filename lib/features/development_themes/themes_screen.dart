import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mp_portal/core/themes_dummy_data.dart';
import 'package:mp_portal/models/development_theme_models.dart';
import 'package:mp_portal/providers/constituency_provider.dart';

class ThemesScreen extends StatelessWidget {
  const ThemesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Development Themes'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth > 1200 ? 4 : constraints.maxWidth > 800 ? 3 : 2;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.1,
              ),
              itemCount: mockCategoriesList.length,
              itemBuilder: (context, index) {
                final category = mockCategoriesList[index];
                return _ThemeCard(category: category);
              },
            );
          },
        ),
      ),
    );
  }
}

class _ThemeCard extends ConsumerWidget {
  final DevelopmentCategory category;

  const _ThemeCard({required this.category});

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'route': return Icons.route;
      case 'water_drop': return Icons.water_drop;
      case 'school': return Icons.school;
      case 'local_hospital': return Icons.local_hospital;
      case 'bolt': return Icons.bolt;
      case 'cleaning_services': return Icons.cleaning_services;
      case 'wash': return Icons.wash;
      case 'agriculture': return Icons.agriculture;
      case 'directions_bus': return Icons.directions_bus;
      case 'delete': return Icons.delete;
      case 'wifi': return Icons.wifi;
      default: return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final constituencyState = ref.watch(constituencyProvider);
    final activeConstituency = constituencyState.constituency ?? 'Bengaluru South';

    // Get number of affected districts in this constituency for this category
    final districts = getConstituencyCategoryData(activeConstituency, category.id);
    // filter out the default fallback district if no data, or keep it for counting
    final districtsCount = districts.length;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(_getIcon(category.icon), color: theme.colorScheme.primary),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Score: ${category.priorityScore}',
                    style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              category.name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${category.totalRequests} Requests',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
                Text(
                  'Trend: ${category.trend}',
                  style: TextStyle(
                    color: category.trend == 'Increasing' ? Colors.orange : Colors.green,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Districts Affected: $districtsCount',
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  context.go('/themes/category/${category.id}');
                },
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('View Details'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
