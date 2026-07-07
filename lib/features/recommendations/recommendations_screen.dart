import 'package:flutter/material.dart';

class RecommendationsScreen extends StatelessWidget {
  const RecommendationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Recommendations'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: const [
          _RecommendationCard(
            projectName: 'Hubli-Dharwad Bypass Repair',
            location: 'Karnataka, Dharwad',
            reason: 'High volume of citizen complaints regarding potholes and accidents.',
            priorityScore: 95,
            confidence: 92,
            populationBenefited: '250,000',
            estimatedBudget: '₹15 Cr',
          ),
          _RecommendationCard(
            projectName: 'North Karnataka Water Supply Pipeline',
            location: 'Karnataka, Belagavi',
            reason: 'Severe water scarcity reported in 15+ villages. Infrastructure gap detected.',
            priorityScore: 88,
            confidence: 85,
            populationBenefited: '120,000',
            estimatedBudget: '₹45 Cr',
          ),
          _RecommendationCard(
            projectName: 'Rural School Infrastructure Upgrade',
            location: 'Maharashtra, Solapur',
            reason: 'Lack of proper sanitation and electricity in 12 primary schools.',
            priorityScore: 82,
            confidence: 90,
            populationBenefited: '5,000 students',
            estimatedBudget: '₹5 Cr',
          ),
        ],
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  final String projectName;
  final String location;
  final String reason;
  final int priorityScore;
  final int confidence;
  final String populationBenefited;
  final String estimatedBudget;

  const _RecommendationCard({
    required this.projectName,
    required this.location,
    required this.reason,
    required this.priorityScore,
    required this.confidence,
    required this.populationBenefited,
    required this.estimatedBudget,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    projectName,
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.purple.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.auto_awesome, size: 16, color: Colors.purple),
                      const SizedBox(width: 4),
                      Text('AI Confidence: $confidence%', style: const TextStyle(color: Colors.purple, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(location, style: const TextStyle(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 16),
            Text(reason, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _Stat(label: 'Priority Score', value: '$priorityScore/100', isAlert: priorityScore > 90),
                _Stat(label: 'Population Impact', value: populationBenefited),
                _Stat(label: 'Est. Budget', value: estimatedBudget),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Approve Project'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  final bool isAlert;

  const _Stat({required this.label, required this.value, this.isAlert = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: isAlert ? Colors.red : Colors.black87,
          ),
        ),
      ],
    );
  }
}
