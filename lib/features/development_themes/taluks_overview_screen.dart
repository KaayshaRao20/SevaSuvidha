import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mp_portal/core/themes_dummy_data.dart';
import 'package:mp_portal/models/development_theme_models.dart';
import 'package:mp_portal/providers/constituency_provider.dart';

class TaluksOverviewScreen extends ConsumerStatefulWidget {
  final String categoryId;
  final String districtId;

  const TaluksOverviewScreen({
    super.key,
    required this.categoryId,
    required this.districtId,
  });

  @override
  ConsumerState<TaluksOverviewScreen> createState() => _TaluksOverviewScreenState();
}

class _TaluksOverviewScreenState extends ConsumerState<TaluksOverviewScreen> {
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

    final rawDistricts = getConstituencyCategoryData(activeConstituency, widget.categoryId);
    final district = rawDistricts.firstWhere(
      (d) => d.id == widget.districtId,
      orElse: () => rawDistricts.first,
    );

    // Filter taluks
    List<TalukAffected> taluks = district.taluks.where((taluk) {
      return taluk.name.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    // Sort
    if (_sortBy == 'Priority') {
      taluks.sort((a, b) => b.priorityScore.compareTo(a.priorityScore));
    } else {
      taluks.sort((a, b) => b.totalRequests.compareTo(a.totalRequests));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('${district.name} - Taluks / Blocks'),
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
                  onPressed: () => context.go('/themes/category/${widget.categoryId}'),
                  child: Text(category.name),
                ),
                const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
                TextButton(
                  onPressed: null,
                  child: Text(
                    district.name,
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
                      hintText: 'Search by Taluk / Block...',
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
            // Taluks List
            Expanded(
              child: taluks.isEmpty
                  ? const Center(child: Text('No taluks/blocks affected in this district.'))
                  : ListView.builder(
                      itemCount: taluks.length,
                      itemBuilder: (context, index) {
                        final taluk = taluks[index];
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
                                        taluk.name,
                                        style: theme.textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          _InfoLabel(
                                            label: 'Total Requests',
                                            value: '${taluk.totalRequests}',
                                          ),
                                          const SizedBox(width: 24),
                                          _InfoLabel(
                                            label: 'Villages/Wards Affected',
                                            value: '${taluk.villages.length}',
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
                                    'Priority: ${taluk.priorityScore}',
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
                                      '/themes/category/${widget.categoryId}/district/${widget.districtId}/taluk/${taluk.id}',
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: const Text('View Villages'),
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

  const _InfoLabel({required this.label, required this.value});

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
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }
}
