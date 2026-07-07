import 'package:latlong2/latlong.dart';
import 'package:flutter/material.dart';

class DemandMarkerData {
  final String id;
  final LatLng position;
  final String name;
  final String category;
  final int reports;
  final int priorityScore;
  final String status;
  final String aiSummary;
  final String infrastructureGap;
  final String populationImpact;
  final String suggestedWork;
  final Map<String, int> breakdown;

  DemandMarkerData({
    required this.id,
    required this.position,
    required this.name,
    required this.category,
    required this.reports,
    required this.priorityScore,
    required this.status,
    required this.aiSummary,
    required this.infrastructureGap,
    required this.populationImpact,
    required this.suggestedWork,
    required this.breakdown,
  });

  Color get priorityColor {
    if (priorityScore >= 90) return Colors.red;
    if (priorityScore >= 70) return Colors.orange;
    if (priorityScore >= 40) return Colors.yellow.shade700;
    return Colors.green;
  }

  String get priorityText {
    if (priorityScore >= 90) return 'Very High Priority';
    if (priorityScore >= 70) return 'High Priority';
    if (priorityScore >= 40) return 'Medium Priority';
    return 'Low Priority';
  }
}

class ConstituencyMapData {
  final LatLng center;
  final double zoom;
  final List<DemandMarkerData> markers;

  ConstituencyMapData({
    required this.center,
    required this.zoom,
    required this.markers,
  });
}

class MapDummyData {
  static final Map<String, ConstituencyMapData> _data = {
    'Bengaluru South': ConstituencyMapData(
      center: const LatLng(12.9259, 77.5910),
      zoom: 12.0,
      markers: [
        DemandMarkerData(
          id: 'bng_1',
          position: const LatLng(12.8399, 77.6770),
          name: 'Electronic City Phase 2',
          category: 'Road Repair',
          reports: 93,
          priorityScore: 96,
          status: 'Pending',
          aiSummary: 'Critical road damage reported after monsoon. Multiple potholes causing severe traffic bottlenecks.',
          infrastructureGap: 'Lack of proper storm water drainage.',
          populationImpact: '35,000+ daily commuters',
          suggestedWork: 'Complete resurfacing of 2.5km stretch.',
          breakdown: {'Photos': 45, 'Voice': 12, 'Text': 20, 'WhatsApp': 10, 'Social Media': 6},
        ),
        DemandMarkerData(
          id: 'bng_2',
          position: const LatLng(12.9298, 77.5834),
          name: 'Jayanagar 4th Block',
          category: 'Water Supply',
          reports: 62,
          priorityScore: 82,
          status: 'Under Review',
          aiSummary: 'Irregular Cauvery water supply over the last 2 weeks.',
          infrastructureGap: 'Aging pipeline infrastructure suspected of major leaks.',
          populationImpact: '15,000 residents',
          suggestedWork: 'Conduct leak detection and replace aging pipes.',
          breakdown: {'Photos': 5, 'Voice': 30, 'Text': 15, 'WhatsApp': 12, 'Social Media': 0},
        ),
      ],
    ),
    'Mumbai South': ConstituencyMapData(
      center: const LatLng(18.9633, 72.8251),
      zoom: 13.0,
      markers: [
        DemandMarkerData(
          id: 'mum_1',
          position: const LatLng(18.9438, 72.8273),
          name: 'Colaba Causeway',
          category: 'Drainage',
          reports: 110,
          priorityScore: 98,
          status: 'Pending',
          aiSummary: 'Severe waterlogging during high tide. Drains are clogged with solid waste.',
          infrastructureGap: 'Inadequate pumping capacity and choked storm drains.',
          populationImpact: '50,000+ residents & tourists',
          suggestedWork: 'Deploy heavy duty de-watering pumps and clear drains.',
          breakdown: {'Photos': 60, 'Voice': 10, 'Text': 20, 'WhatsApp': 15, 'Social Media': 5},
        ),
        DemandMarkerData(
          id: 'mum_2',
          position: const LatLng(18.9567, 72.8122),
          name: 'Malabar Hill',
          category: 'Street Lighting',
          reports: 25,
          priorityScore: 65,
          status: 'Scheduled',
          aiSummary: 'Several street lights along the pedestrian walkway are malfunctioning.',
          infrastructureGap: 'Outdated fixtures damaged by heavy rain.',
          populationImpact: '10,000 residents',
          suggestedWork: 'Replace fixtures with smart LED lights.',
          breakdown: {'Photos': 10, 'Voice': 5, 'Text': 5, 'WhatsApp': 5, 'Social Media': 0},
        ),
      ],
    ),
    'New Delhi': ConstituencyMapData(
      center: const LatLng(28.6139, 77.2090),
      zoom: 12.5,
      markers: [
        DemandMarkerData(
          id: 'del_1',
          position: const LatLng(28.6270, 77.2166), // Connaught Place
          name: 'Connaught Place',
          category: 'Sanitation',
          reports: 145,
          priorityScore: 90,
          status: 'Under Review',
          aiSummary: 'High accumulation of solid waste in commercial zones during weekends.',
          infrastructureGap: 'Insufficient waste bins and collection frequency.',
          populationImpact: '100,000+ visitors',
          suggestedWork: 'Increase waste collection frequency and install smart bins.',
          breakdown: {'Photos': 80, 'Voice': 15, 'Text': 30, 'WhatsApp': 10, 'Social Media': 10},
        ),
      ],
    ),
  };

  static ConstituencyMapData getMapDataForConstituency(String? constituencyName) {
    if (constituencyName != null && _data.containsKey(constituencyName)) {
      return _data[constituencyName]!;
    }
    // Fallback data if constituency not found
    return ConstituencyMapData(
      center: const LatLng(20.5937, 78.9629), // Center of India
      zoom: 5.0,
      markers: [
        DemandMarkerData(
          id: 'default_1',
          position: const LatLng(20.5937, 78.9629),
          name: 'Constituency Center',
          category: 'General Infrastructure',
          reports: 10,
          priorityScore: 50,
          status: 'Pending',
          aiSummary: 'General overview for the selected constituency. Details are being fetched.',
          infrastructureGap: 'Data collection in progress.',
          populationImpact: 'Unknown',
          suggestedWork: 'Pending field survey.',
          breakdown: {'Photos': 2, 'Voice': 2, 'Text': 4, 'WhatsApp': 2, 'Social Media': 0},
        )
      ],
    );
  }
}
