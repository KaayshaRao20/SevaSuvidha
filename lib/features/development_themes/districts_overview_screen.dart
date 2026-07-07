import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mp_portal/core/themes_dummy_data.dart';
import 'package:mp_portal/models/development_theme_models.dart';
import 'package:mp_portal/providers/constituency_provider.dart';

class DistrictsOverviewScreen extends ConsumerStatefulWidget {
  final String categoryId;

  const DistrictsOverviewScreen({super.key, required this.categoryId});

  @override
  ConsumerState<DistrictsOverviewScreen> createState() => _DistrictsOverviewScreenState();
}

class _DistrictsOverviewScreenState extends ConsumerState<DistrictsOverviewScreen> {
  String _searchQuery = '';
  String _sortBy = 'Priority';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final constituencyState = ref.watch(constituencyProvider);
    final activeConstituency = constituencyState.constituency ?? 'Bengaluru South';

    final category = mockCategoriesList.firstWhere(
      (c) => c.id == widget.categoryId,
      orElse: () => mockCategoriesList.first,
    );

    // Get districts affected in this constituency for this category
    final rawDistricts = getConstituencyCategoryData(activeConstituency, widget.categoryId);

    // Filter districts
    List<DistrictAffected> districts = rawDistricts.where((district) {
      return district.name.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    // Sort districts
    if (_sortBy == 'Priority') {
      districts.sort((a, b) => b.priorityScore.compareTo(a.priorityScore));
    } else {
      districts.sort((a, b) => b.totalRequests.compareTo(a.totalRequests));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('${category.name} - Affected Districts'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Breadcrumbs
            Row(
              children: [
                TextButton(
                  onPressed: () => context.go('/themes'),
                  child: const Text('Themes'),
                ),
                const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
                TextButton(
                  onPressed: null,
                  child: Text(
                    category.name,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Search and Filters
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search by District...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 16),
                DropdownButton<String>(
                  value: _sortBy,
                  items: const [
                    DropdownMenuItem(value: 'Priority', child: Text('Sort by Priority')),
                    DropdownMenuItem(value: 'Requests', child: Text('Sort by Requests')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _sortBy = value;
                      });
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Districts List
            Expanded(
              child: districts.isEmpty
                  ? const Center(child: Text('No districts affected in this constituency.'))
                  : ListView.builder(
                      itemCount: districts.length,
                      itemBuilder: (context, index) {
                        final district = districts[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        district.name,
                                        style: theme.textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          _InfoLabel(
                                            label: 'Total Requests',
                                            value: '${district.totalRequests}',
                                          ),
                                          const SizedBox(width: 24),
                                          _InfoLabel(
                                            label: 'Taluks Affected',
                                            value: '${district.taluks.length}',
                                          ),
                                          const SizedBox(width: 24),
                                          _InfoLabel(
                                            label: 'Trend',
                                            value: district.trend,
                                            valueColor: district.trend == 'Increasing'
                                                ? Colors.orange
                                                : Colors.green,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.red.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    'Priority: ${district.priorityScore}',
                                    style: const TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 24),
                                ElevatedButton(
                                  onPressed: () {
                                    context.go(
                                      '/themes/category/${widget.categoryId}/district/${district.id}',
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: const Text('View Taluks'),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoLabel extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoLabel({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(color: Colors.grey[600], fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: valueColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }
}
