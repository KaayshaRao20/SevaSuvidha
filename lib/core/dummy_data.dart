class DummyData {
  static const totalRequests = 14502;
  static const requestsInQueue = 3204;
  static const highPriorityRequests = 1205;
  static const aiRecommendedProjects = 45;
  static const statesCovered = 6;
  static const districtsCovered = 42;
  static const averageAiPriorityScore = 84.5;
  
  static const developmentCategories = [
    {'name': 'Road Repair', 'requests': 3450, 'priority': 92, 'icon': 'route'},
    {'name': 'Water Supply', 'requests': 2890, 'priority': 88, 'icon': 'water_drop'},
    {'name': 'School Infrastructure', 'requests': 2100, 'priority': 85, 'icon': 'school'},
    {'name': 'Healthcare', 'requests': 1950, 'priority': 95, 'icon': 'local_hospital'},
    {'name': 'Electricity', 'requests': 1600, 'priority': 80, 'icon': 'bolt'},
    {'name': 'Drainage', 'requests': 1200, 'priority': 75, 'icon': 'cleaning_services'},
    {'name': 'Sanitation', 'requests': 900, 'priority': 78, 'icon': 'wash'},
    {'name': 'Agriculture', 'requests': 850, 'priority': 70, 'icon': 'agriculture'},
  ];

  static const monthlyTrends = [
    {'month': 'Jan', 'requests': 1200},
    {'month': 'Feb', 'requests': 1400},
    {'month': 'Mar', 'requests': 1100},
    {'month': 'Apr', 'requests': 1600},
    {'month': 'May', 'requests': 2100},
    {'month': 'Jun', 'requests': 1800},
  ];

  static const aiInsights = [
    "Road Repair requests increased by 38% in Bengaluru South.",
    "Water Supply requests are concentrated in North Karnataka.",
    "School Infrastructure demand is highest in rural districts.",
  ];
}
