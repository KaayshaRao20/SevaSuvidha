class ConstituencyData {
  final int totalRequests;
  final int requestsInQueue;
  final int highPriorityRequests;
  final double averageAiPriorityScore;
  final List<Map<String, dynamic>> monthlyTrends;
  final List<Map<String, dynamic>> categoryDistribution;
  final List<String> aiInsights;

  const ConstituencyData({
    required this.totalRequests,
    required this.requestsInQueue,
    required this.highPriorityRequests,
    required this.averageAiPriorityScore,
    required this.monthlyTrends,
    required this.categoryDistribution,
    required this.aiInsights,
  });
}

final Map<String, ConstituencyData> mockConstituencyData = {
  'Bengaluru South': const ConstituencyData(
    totalRequests: 3450,
    requestsInQueue: 820,
    highPriorityRequests: 420,
    averageAiPriorityScore: 92.4,
    monthlyTrends: [
      {'month': 'Jan', 'requests': 450},
      {'month': 'Feb', 'requests': 520},
      {'month': 'Mar', 'requests': 480},
      {'month': 'Apr', 'requests': 610},
      {'month': 'May', 'requests': 720},
      {'month': 'Jun', 'requests': 670},
    ],
    categoryDistribution: [
      {'category': 'Road', 'value': 1200},
      {'category': 'Water', 'value': 850},
      {'category': 'School', 'value': 600},
      {'category': 'Health', 'value': 800},
    ],
    aiInsights: [
      "Road Repair requests increased by 38% in Bengaluru South (primarily Sarjapur and HSR Layout).",
      "Drinking water pipeline installation requested in 5 wards.",
      "High concentration of school upgrade requests in rural fringe zones.",
    ],
  ),
  'Mysuru': const ConstituencyData(
    totalRequests: 1850,
    requestsInQueue: 410,
    highPriorityRequests: 190,
    averageAiPriorityScore: 81.2,
    monthlyTrends: [
      {'month': 'Jan', 'requests': 210},
      {'month': 'Feb', 'requests': 240},
      {'month': 'Mar', 'requests': 280},
      {'month': 'Apr', 'requests': 310},
      {'month': 'May', 'requests': 390},
      {'month': 'Jun', 'requests': 420},
    ],
    categoryDistribution: [
      {'category': 'Road', 'value': 600},
      {'category': 'Water', 'value': 500},
      {'category': 'School', 'value': 450},
      {'category': 'Health', 'value': 300},
    ],
    aiInsights: [
      "Water Supply requests concentrated in North Mysuru villages.",
      "Heritage road preservation and repairs requested near central zones.",
      "Primary health centers report a shortage of medical supplies in 4 villages.",
    ],
  ),
  'Pune': const ConstituencyData(
    totalRequests: 4890,
    requestsInQueue: 1120,
    highPriorityRequests: 580,
    averageAiPriorityScore: 89.5,
    monthlyTrends: [
      {'month': 'Jan', 'requests': 700},
      {'month': 'Feb', 'requests': 750},
      {'month': 'Mar', 'requests': 820},
      {'month': 'Apr', 'requests': 900},
      {'month': 'May', 'requests': 850},
      {'month': 'Jun', 'requests': 870},
    ],
    categoryDistribution: [
      {'category': 'Road', 'value': 1800},
      {'category': 'Water', 'value': 1400},
      {'category': 'School', 'value': 890},
      {'category': 'Health', 'value': 800},
    ],
    aiInsights: [
      "Traffic congestion & drainage issues are highly correlated in Hinjewadi.",
      "Garbage processing facility expansion requested near Uruli Devachi.",
      "Load shedding reports reduced after substation repairs.",
    ],
  ),
  'Hyderabad': const ConstituencyData(
    totalRequests: 5200,
    requestsInQueue: 1400,
    highPriorityRequests: 620,
    averageAiPriorityScore: 91.0,
    monthlyTrends: [
      {'month': 'Jan', 'requests': 800},
      {'month': 'Feb', 'requests': 850},
      {'month': 'Mar', 'requests': 900},
      {'month': 'Apr', 'requests': 950},
      {'month': 'May', 'requests': 880},
      {'month': 'Jun', 'requests': 820},
    ],
    categoryDistribution: [
      {'category': 'Road', 'value': 2100},
      {'category': 'Water', 'value': 1500},
      {'category': 'School', 'value': 900},
      {'category': 'Health', 'value': 700},
    ],
    aiInsights: [
      "Old City heritage zones require immediate drinking water line replacement.",
      "Road widening demands are high around IT corridors.",
      "School sanitation infrastructure is critically low in 18 government schools.",
    ],
  ),
  'Chennai South': const ConstituencyData(
    totalRequests: 3950,
    requestsInQueue: 980,
    highPriorityRequests: 480,
    averageAiPriorityScore: 86.8,
    monthlyTrends: [
      {'month': 'Jan', 'requests': 550},
      {'month': 'Feb', 'requests': 580},
      {'month': 'Mar', 'requests': 620},
      {'month': 'Apr', 'requests': 680},
      {'month': 'May', 'requests': 750},
      {'month': 'Jun', 'requests': 770},
    ],
    categoryDistribution: [
      {'category': 'Road', 'value': 1500},
      {'category': 'Water', 'value': 1200},
      {'category': 'School', 'value': 650},
      {'category': 'Health', 'value': 600},
    ],
    aiInsights: [
      "Coastal drainage systems require desilting before the monsoon season.",
      "Water desalination plant supply issues reported in ECR layouts.",
      "Smart classroom requests increase in Adyar constituency schools.",
    ],
  ),
};
