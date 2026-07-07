import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mp_portal/core/themes_dummy_data.dart';
import 'package:mp_portal/models/development_theme_models.dart';
import 'package:mp_portal/providers/constituency_provider.dart';

class IssueClustersScreen extends ConsumerStatefulWidget {
  final String categoryId;
  final String districtId;
  final String talukId;
  final String villageId;

  const IssueClustersScreen({
    super.key,
    required this.categoryId,
    required this.districtId,
    required this.talukId,
    required this.villageId,
  });

  @override
  ConsumerState<IssueClustersScreen> createState() => _IssueClustersScreenState();
}

class _IssueClustersScreenState extends ConsumerState<IssueClustersScreen> {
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

    final taluk = district.taluks.firstWhere(
      (t) => t.id == widget.talukId,
      orElse: () => district.taluks.first,
    );

    final village = taluk.villages.firstWhere(
      (v) => v.id == widget.villageId,
      orElse: () => taluk.villages.first,
    );

    // Filter
    List<IssueCluster> clusters = village.issueClusters.where((cluster) {
      return cluster.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          cluster.summary.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    // Sort
    if (_sortBy == 'Priority') {
      clusters.sort((a, b) => b.priorityScore.compareTo(a.priorityScore));
    } else {
      clusters.sort((a, b) => b.submissions.total.compareTo(a.submissions.total));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('${village.name} - AI Issue Clusters'),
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
                  onPressed: () => context.go('/themes/category/${widget.categoryId}/district/${widget.districtId}'),
                  child: Text(district.name),
                ),
                const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
                TextButton(
                  onPressed: () => context.go('/themes/category/${widget.categoryId}/district/${widget.districtId}/taluk/${widget.talukId}'),
                  child: Text(taluk.name),
                ),
                const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
                TextButton(
                  onPressed: null,
                  child: Text(
                    village.name,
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
                      hintText: 'Search by Issue or Summary...',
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
                    DropdownMenuItem(value: 'Submissions', child: Text('Sort by Reports')),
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
            // Clusters List
            Expanded(
              child: clusters.isEmpty
                  ? const Center(child: Text('No issue clusters identified.'))
                  : ListView.builder(
                      itemCount: clusters.length,
                      itemBuilder: (context, index) {
                        final cluster = clusters[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 24),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.all(24.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        cluster.title,
                                        style: theme.textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.red.withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        'Priority Score: ${cluster.priorityScore}',
                                        style: const TextStyle(
                                          color: Colors.red,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    const Icon(Icons.location_on, size: 16, color: Colors.grey),
                                    const SizedBox(width: 4),
                                    Text(
                                      cluster.exactLocation,
                                      style: const TextStyle(color: Colors.grey),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  cluster.summary,
                                  style: const TextStyle(fontSize: 15, height: 1.4),
                                ),
                                const SizedBox(height: 20),
                                const Divider(),
                                const SizedBox(height: 12),
                                // Submission Breakdown
                                const Text(
                                  'Submission Breakdown',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Wrap(
                                  spacing: 12,
                                  runSpacing: 8,
                                  children: [
                                    _BreakdownChip(
                                      icon: Icons.photo_library,
                                      label: 'Photos',
                                      count: cluster.submissions.photos,
                                    ),
                                    _BreakdownChip(
                                      icon: Icons.mic,
                                      label: 'Voice',
                                      count: cluster.submissions.voiceRecordings,
                                    ),
                                    _BreakdownChip(
                                      icon: Icons.text_snippet,
                                      label: 'Text',
                                      count: cluster.submissions.textRequests,
                                    ),
                                    _BreakdownChip(
                                      icon: Icons.chat,
                                      label: 'WhatsApp',
                                      count: cluster.submissions.whatsappMessages,
                                    ),
                                    _BreakdownChip(
                                      icon: Icons.public,
                                      label: 'Social Media',
                                      count: cluster.submissions.socialMediaPosts,
                                    ),
                                    _BreakdownChip(
                                      icon: Icons.mail_outline,
                                      label: 'Letters',
                                      count: cluster.submissions.letters,
                                    ),
                                    _BreakdownChip(
                                      icon: Icons.groups,
                                      label: 'Public Meetings',
                                      count: cluster.submissions.publicMeetings,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Total Submissions: ${cluster.submissions.total}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blueAccent,
                                      ),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        context.go(
                                          '/themes/category/${widget.categoryId}/district/${widget.districtId}/taluk/${widget.talukId}/village/${widget.villageId}/issue/${cluster.id}',
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: theme.colorScheme.primary,
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                      ),
                                      child: const Text('View Complete Analysis'),
                                    ),
                                  ],
                                )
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

class _BreakdownChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final int count;

  const _BreakdownChip({
    required this.icon,
    required this.label,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    if (count == 0) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.blueGrey),
          const SizedBox(width: 6),
          Text('$label – $count', style: const TextStyle(fontSize: 12, color: Colors.black87)),
        ],
      ),
    );
  }
}
