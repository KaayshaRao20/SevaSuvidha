class DevelopmentCategory {
  final String id;
  final String name;
  final String icon;
  final int totalRequests;
  final int priorityScore;
  final String trend; // 'Increasing', 'Stable', 'Decreasing'

  const DevelopmentCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.totalRequests,
    required this.priorityScore,
    required this.trend,
  });
}

class DistrictAffected {
  final String id;
  final String name;
  final int totalRequests;
  final int priorityScore;
  final String trend;
  final List<TalukAffected> taluks;

  const DistrictAffected({
    required this.id,
    required this.name,
    required this.totalRequests,
    required this.priorityScore,
    required this.trend,
    required this.taluks,
  });
}

class TalukAffected {
  final String id;
  final String name;
  final int totalRequests;
  final int priorityScore;
  final List<VillageAffected> villages;

  const TalukAffected({
    required this.id,
    required this.name,
    required this.totalRequests,
    required this.priorityScore,
    required this.villages,
  });
}

class VillageAffected {
  final String id;
  final String name;
  final int totalRequests;
  final int priorityScore;
  final List<IssueCluster> issueClusters;

  const VillageAffected({
    required this.id,
    required this.name,
    required this.totalRequests,
    required this.priorityScore,
    required this.issueClusters,
  });
}

class SubmissionBreakdown {
  final int photos;
  final int voiceRecordings;
  final int textRequests;
  final int whatsappMessages;
  final int socialMediaPosts;
  final int letters;
  final int publicMeetings;

  const SubmissionBreakdown({
    required this.photos,
    required this.voiceRecordings,
    required this.textRequests,
    required this.whatsappMessages,
    required this.socialMediaPosts,
    required this.letters,
    required this.publicMeetings,
  });

  int get total =>
      photos +
      voiceRecordings +
      textRequests +
      whatsappMessages +
      socialMediaPosts +
      letters +
      publicMeetings;
}

class IssueCluster {
  final String id;
  final String title;
  final String summary;
  final String category;
  final String exactLocation;
  final String taluk;
  final String village;
  final String districtName;
  final String stateName;
  final int priorityScore;
  final SubmissionBreakdown submissions;
  final String status;
  final String timeline;
  final String populationAffected;
  final String currentCondition;
  final String infrastructureGap;
  final String estimatedBudget;
  final double latitude;
  final double longitude;

  const IssueCluster({
    required this.id,
    required this.title,
    required this.summary,
    required this.category,
    required this.exactLocation,
    required this.taluk,
    required this.village,
    required this.districtName,
    required this.stateName,
    required this.priorityScore,
    required this.submissions,
    required this.status,
    required this.timeline,
    required this.populationAffected,
    required this.currentCondition,
    required this.infrastructureGap,
    required this.estimatedBudget,
    required this.latitude,
    required this.longitude,
  });
}
