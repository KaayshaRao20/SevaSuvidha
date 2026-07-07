import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter/material.dart';

class HotspotModel {
  final String id;
  final String constituencyId;
  final GeoPoint location;
  final String name;
  final String category;
  final int reports;
  final int priorityScore;
  final String status;
  final String aiSummary;
  final String infrastructureGap;
  final String populationImpact;
  final String suggestedWork;
  final Map<String, dynamic> breakdown;

  HotspotModel({
    required this.id,
    required this.constituencyId,
    required this.location,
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

  factory HotspotModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return HotspotModel(
      id: doc.id,
      constituencyId: data['constituencyId'] ?? '',
      location: data['location'] as GeoPoint? ?? const GeoPoint(0, 0),
      name: data['name'] ?? '',
      category: data['category'] ?? '',
      reports: data['reports']?.toInt() ?? 0,
      priorityScore: data['priorityScore']?.toInt() ?? 0,
      status: data['status'] ?? 'Pending',
      aiSummary: data['aiSummary'] ?? '',
      infrastructureGap: data['infrastructureGap'] ?? '',
      populationImpact: data['populationImpact'] ?? '',
      suggestedWork: data['suggestedWork'] ?? '',
      breakdown: data['breakdown'] as Map<String, dynamic>? ?? {},
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'constituencyId': constituencyId,
      'location': location,
      'name': name,
      'category': category,
      'reports': reports,
      'priorityScore': priorityScore,
      'status': status,
      'aiSummary': aiSummary,
      'infrastructureGap': infrastructureGap,
      'populationImpact': populationImpact,
      'suggestedWork': suggestedWork,
      'breakdown': breakdown,
    };
  }

  LatLng get latLng => LatLng(location.latitude, location.longitude);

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
