import 'package:mp_portal/models/development_theme_models.dart';

final List<DevelopmentCategory> mockCategoriesList = [
  const DevelopmentCategory(id: 'road_repair', name: 'Road Repair', icon: 'route', totalRequests: 3450, priorityScore: 92, trend: 'Increasing'),
  const DevelopmentCategory(id: 'water_supply', name: 'Water Supply', icon: 'water_drop', totalRequests: 2890, priorityScore: 88, trend: 'Stable'),
  const DevelopmentCategory(id: 'school_infrastructure', name: 'School Infrastructure', icon: 'school', totalRequests: 2100, priorityScore: 85, trend: 'Decreasing'),
  const DevelopmentCategory(id: 'healthcare', name: 'Healthcare', icon: 'local_hospital', totalRequests: 1950, priorityScore: 95, trend: 'Increasing'),
  const DevelopmentCategory(id: 'electricity', name: 'Electricity', icon: 'bolt', totalRequests: 1600, priorityScore: 80, trend: 'Stable'),
  const DevelopmentCategory(id: 'drainage', name: 'Drainage', icon: 'cleaning_services', totalRequests: 1200, priorityScore: 75, trend: 'Increasing'),
  const DevelopmentCategory(id: 'sanitation', name: 'Sanitation', icon: 'wash', totalRequests: 900, priorityScore: 78, trend: 'Stable'),
  const DevelopmentCategory(id: 'agriculture', name: 'Agriculture', icon: 'agriculture', totalRequests: 850, priorityScore: 70, trend: 'Stable'),
  const DevelopmentCategory(id: 'public_transport', name: 'Public Transport', icon: 'directions_bus', totalRequests: 720, priorityScore: 73, trend: 'Increasing'),
  const DevelopmentCategory(id: 'waste_management', name: 'Waste Management', icon: 'delete', totalRequests: 640, priorityScore: 68, trend: 'Stable'),
  const DevelopmentCategory(id: 'digital_infrastructure', name: 'Digital Infrastructure', icon: 'wifi', totalRequests: 580, priorityScore: 81, trend: 'Increasing'),
];

final Map<String, Map<String, List<DistrictAffected>>> mockConstituencyThemesData = {
  'Bengaluru South': {
    'road_repair': [
      DistrictAffected(
        id: 'blr_urban',
        name: 'Bengaluru Urban',
        totalRequests: 248,
        priorityScore: 94,
        trend: 'Increasing',
        taluks: [
          TalukAffected(
            id: 'anekal',
            name: 'Anekal',
            totalRequests: 148,
            priorityScore: 92,
            villages: [
              VillageAffected(
                id: 'sarjapur_ward_5',
                name: 'Sarjapur Ward 5',
                totalRequests: 80,
                priorityScore: 90,
                issueClusters: [
                  IssueCluster(
                    id: 'blr_road_1',
                    title: 'Sarjapur Bypass & HSR Link Potholes',
                    summary: 'AI detected a cluster of complaints reporting severe potholes and asphalt erosion along HSR link road. High risk of accidents reported by commuters.',
                    category: 'Road Repair',
                    exactLocation: 'Sarjapur Link Road, HSR Sector 2',
                    taluk: 'Anekal',
                    village: 'Sarjapur Ward 5',
                    districtName: 'Bengaluru Urban',
                    stateName: 'Karnataka',
                    priorityScore: 95,
                    submissions: const SubmissionBreakdown(
                      photos: 18,
                      voiceRecordings: 12,
                      textRequests: 34,
                      whatsappMessages: 21,
                      socialMediaPosts: 8,
                      letters: 4,
                      publicMeetings: 10,
                    ),
                    status: 'Under Review',
                    timeline: 'Reported 14 days ago',
                    populationAffected: '250,000 Commuters',
                    currentCondition: 'Dilapidated road structure with deep potholes.',
                    infrastructureGap: 'No stormwater drains alongside the highway.',
                    estimatedBudget: '₹15 Crores',
                    latitude: 12.9250,
                    longitude: 77.6890,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
    'water_supply': [
      DistrictAffected(
        id: 'blr_urban_water',
        name: 'Bengaluru Urban',
        totalRequests: 180,
        priorityScore: 89,
        trend: 'Stable',
        taluks: [
          TalukAffected(
            id: 'begur',
            name: 'Begur',
            totalRequests: 90,
            priorityScore: 85,
            villages: [
              VillageAffected(
                id: 'begur_ward_2',
                name: 'Begur Ward 2',
                totalRequests: 45,
                priorityScore: 82,
                issueClusters: [
                  IssueCluster(
                    id: 'blr_water_1',
                    title: 'Cauvery Water Connection Pipeline Gap',
                    summary: 'AI identified a water pipeline gap of 2.4 km in Begur area, causing 15,000 residents to rely completely on water tankers.',
                    category: 'Water Supply',
                    exactLocation: 'Begur Lake Road Layouts',
                    taluk: 'Begur',
                    village: 'Begur Ward 2',
                    districtName: 'Bengaluru Urban',
                    stateName: 'Karnataka',
                    priorityScore: 88,
                    submissions: const SubmissionBreakdown(
                      photos: 10,
                      voiceRecordings: 24,
                      textRequests: 15,
                      whatsappMessages: 30,
                      socialMediaPosts: 5,
                      letters: 8,
                      publicMeetings: 12,
                    ),
                    status: 'Proposed',
                    timeline: 'Reported 30 days ago',
                    populationAffected: '15,000 Residents',
                    currentCondition: 'Groundwater depletion, complete reliance on private tanker suppliers.',
                    infrastructureGap: 'Lack of main feeder pipeline from water reservoir.',
                    estimatedBudget: '₹8.5 Crores',
                    latitude: 12.8940,
                    longitude: 77.6320,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  },
  'Mysuru': {
    'road_repair': [
      DistrictAffected(
        id: 'mys_district',
        name: 'Mysuru District',
        totalRequests: 145,
        priorityScore: 82,
        trend: 'Stable',
        taluks: [
          TalukAffected(
            id: 'mysuru_taluk',
            name: 'Mysuru Taluk',
            totalRequests: 95,
            priorityScore: 80,
            villages: [
              VillageAffected(
                id: 'hebbal_ward_2',
                name: 'Hebbal Ward 2',
                totalRequests: 50,
                priorityScore: 78,
                issueClusters: [
                  IssueCluster(
                    id: 'mys_road_1',
                    title: 'Hebbal Industrial Area Access Roads',
                    summary: 'Commercial trucks facing navigation issues due to road collapse at multiple points in Hebbal Industrial Area.',
                    category: 'Road Repair',
                    exactLocation: 'Hebbal Industrial Main Road',
                    taluk: 'Mysuru Taluk',
                    village: 'Hebbal Ward 2',
                    districtName: 'Mysuru District',
                    stateName: 'Karnataka',
                    priorityScore: 82,
                    submissions: const SubmissionBreakdown(
                      photos: 10,
                      voiceRecordings: 3,
                      textRequests: 15,
                      whatsappMessages: 12,
                      socialMediaPosts: 4,
                      letters: 5,
                      publicMeetings: 2,
                    ),
                    status: 'Under Review',
                    timeline: 'Reported 12 days ago',
                    populationAffected: '15,000 Employees',
                    currentCondition: 'Uneven surface, heavy vehicle traffic deterioration.',
                    infrastructureGap: 'Reinforcement for heavy axled loads needed.',
                    estimatedBudget: '₹4.5 Crores',
                    latitude: 12.3550,
                    longitude: 76.6200,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  },
  'Pune': {
    'road_repair': [
      DistrictAffected(
        id: 'pune_district',
        name: 'Pune District',
        totalRequests: 420,
        priorityScore: 88,
        trend: 'Increasing',
        taluks: [
          TalukAffected(
            id: 'mulshi',
            name: 'Mulshi (Hinjewadi)',
            totalRequests: 210,
            priorityScore: 86,
            villages: [
              VillageAffected(
                id: 'hinjewadi_phase_1',
                name: 'Hinjewadi Phase 1',
                totalRequests: 110,
                priorityScore: 84,
                issueClusters: [
                  IssueCluster(
                    id: 'pune_road_1',
                    title: 'Hinjewadi IT Park Main Access Road Cracks',
                    summary: 'AI detected a cluster of complaints reporting heavy traffic jams due to major cracks and road cave-ins on Phase 1 road.',
                    category: 'Road Repair',
                    exactLocation: 'Hinjewadi Phase 1 Main Road',
                    taluk: 'Mulshi',
                    village: 'Hinjewadi Phase 1',
                    districtName: 'Pune District',
                    stateName: 'Maharashtra',
                    priorityScore: 89,
                    submissions: const SubmissionBreakdown(
                      photos: 25,
                      voiceRecordings: 15,
                      textRequests: 50,
                      whatsappMessages: 40,
                      socialMediaPosts: 20,
                      letters: 2,
                      publicMeetings: 4,
                    ),
                    status: 'Under Review',
                    timeline: 'Reported 5 days ago',
                    populationAffected: '100,000 Commuters',
                    currentCondition: 'Major road surface disintegration under flyover.',
                    infrastructureGap: 'Water leak from flyover drainage pipe eroding road.',
                    estimatedBudget: '₹5.5 Crores',
                    latitude: 18.5913,
                    longitude: 73.7389,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  },
  'Hyderabad': {},
  'Chennai South': {},
};

// Helper function to return empty mock structure if a constituency doesn't have custom data
List<DistrictAffected> getConstituencyCategoryData(String constituency, String categoryId) {
  final constituencyData = mockConstituencyThemesData[constituency];
  if (constituencyData != null) {
    final categoryData = constituencyData[categoryId];
    if (categoryData != null) {
      return categoryData;
    }
  }

  // Fallback default data structure dynamically matching the selected constituency/category
  return [
    DistrictAffected(
      id: 'default_district',
      name: 'Central District',
      totalRequests: 120,
      priorityScore: 78,
      trend: 'Stable',
      taluks: [
        TalukAffected(
          id: 'default_taluk',
          name: 'Main Taluk',
          totalRequests: 70,
          priorityScore: 75,
          villages: [
            VillageAffected(
              id: 'default_village',
              name: 'Ward 1',
              totalRequests: 35,
              priorityScore: 72,
              issueClusters: [
                IssueCluster(
                  id: 'default_issue',
                  title: 'Recurring $categoryId Infrastructure issue',
                  summary: 'AI detected a cluster of submissions regarding $categoryId requirements in central Ward 1.',
                  category: categoryId,
                  exactLocation: 'Ward 1 Central Street',
                  taluk: 'Main Taluk',
                  village: 'Ward 1',
                  districtName: 'Central District',
                  stateName: 'State',
                  priorityScore: 75,
                  submissions: const SubmissionBreakdown(
                    photos: 5,
                    voiceRecordings: 4,
                    textRequests: 10,
                    whatsappMessages: 8,
                    socialMediaPosts: 2,
                    letters: 1,
                    publicMeetings: 2,
                  ),
                  status: 'Proposed',
                  timeline: 'Reported 10 days ago',
                  populationAffected: '10,000 Residents',
                  currentCondition: 'Needs upgrades and repair work.',
                  infrastructureGap: 'Lack of proper facilities.',
                  estimatedBudget: '₹2.5 Crores',
                  latitude: 17.3850,
                  longitude: 78.4867,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ];
}
