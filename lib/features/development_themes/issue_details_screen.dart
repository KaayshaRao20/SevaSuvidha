import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mp_portal/core/themes_dummy_data.dart';
import 'package:mp_portal/providers/constituency_provider.dart';

class IssueDetailsScreen extends ConsumerWidget {
  final String categoryId;
  final String districtId;
  final String talukId;
  final String villageId;
  final String issueId;

  const IssueDetailsScreen({
    super.key,
    required this.categoryId,
    required this.districtId,
    required this.talukId,
    required this.villageId,
    required this.issueId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final constituencyState = ref.watch(constituencyProvider);
    final activeConstituency = constituencyState.constituency ?? 'Bengaluru South';

    final category = mockCategoriesList.firstWhere(
      (c) => c.id == categoryId,
      orElse: () => mockCategoriesList.first,
    );

    final rawDistricts = getConstituencyCategoryData(activeConstituency, categoryId);
    final district = rawDistricts.firstWhere(
      (d) => d.id == districtId,
      orElse: () => rawDistricts.first,
    );

    final taluk = district.taluks.firstWhere(
      (t) => t.id == talukId,
      orElse: () => district.taluks.first,
    );

    final village = taluk.villages.firstWhere(
      (v) => v.id == villageId,
      orElse: () => taluk.villages.first,
    );

    final cluster = village.issueClusters.firstWhere(
      (i) => i.id == issueId,
      orElse: () => village.issueClusters.first,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Complete AI Analysis'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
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
                  onPressed: () => context.go('/themes/category/$categoryId'),
                  child: Text(category.name),
                ),
                const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
                TextButton(
                  onPressed: () => context.go(
                    '/themes/category/$categoryId/district/$districtId',
                  ),
                  child: Text(district.name),
                ),
                const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
                TextButton(
                  onPressed: () => context.go(
                    '/themes/category/$categoryId/district/$districtId/taluk/$talukId',
                  ),
                  child: Text(taluk.name),
                ),
                const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
                TextButton(
                  onPressed: () => context.go(
                    '/themes/category/$categoryId/district/$districtId/taluk/$talukId/village/$villageId',
                  ),
                  child: Text(village.name),
                ),
                const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
                TextButton(
                  onPressed: null,
                  child: Text(
                    cluster.id,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Details Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                cluster.title,
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  _StatusChip(status: cluster.status),
                                  const SizedBox(width: 12),
                                  Text(
                                    cluster.timeline,
                                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Priority Score: ${cluster.priorityScore}',
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Divider(),
                    const SizedBox(height: 24),
                    // Main Grid
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left section: Meta and summaries
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'AI Summary & Diagnostics',
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                cluster.summary,
                                style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black87),
                              ),
                              const SizedBox(height: 32),
                              const Text(
                                'Infrastructure Assessment',
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                              ),
                              const SizedBox(height: 16),
                              _AssessWidget(
                                title: 'Current Infrastructure Condition',
                                content: cluster.currentCondition,
                              ),
                              const SizedBox(height: 16),
                              _AssessWidget(
                                title: 'Infrastructure Gap',
                                content: cluster.infrastructureGap,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 48),
                        // Right section: Metrics & Details
                        Expanded(
                          flex: 1,
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Project Details',
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                                const SizedBox(height: 16),
                                _MetaRow(label: 'Theme', value: cluster.category),
                                _MetaRow(label: 'State', value: cluster.stateName),
                                _MetaRow(label: 'District', value: cluster.districtName),
                                _MetaRow(label: 'Taluk/Block', value: cluster.taluk),
                                _MetaRow(label: 'Village/Ward', value: cluster.village),
                                _MetaRow(label: 'Population Affected', value: cluster.populationAffected),
                                _MetaRow(
                                  label: 'Estimated Budget',
                                  value: cluster.estimatedBudget,
                                  valueColor: Colors.blue.shade700,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                    const Divider(),
                    const SizedBox(height: 24),
                    // Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () {
                            context.go('/map');
                          },
                          icon: const Icon(Icons.map_outlined),
                          label: const Text('View on Map'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton.icon(
                          onPressed: () {
                            context.go('/recommendations');
                          },
                          icon: const Icon(Icons.lightbulb_outline),
                          label: const Text('AI Recommendation'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.colorScheme.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color = Colors.orange;
    if (status == 'Approved') color = Colors.green;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        status,
        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _MetaRow({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: valueColor ?? Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

class _AssessWidget extends StatelessWidget {
  final String title;
  final String content;

  const _AssessWidget({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.blueGrey),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.4),
          ),
        ],
      ),
    );
  }
}
