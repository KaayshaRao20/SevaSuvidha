import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mp_portal/models/hotspot_model.dart';
import 'package:mp_portal/providers/constituency_provider.dart';

final mapRepositoryProvider = Provider<MapRepository>((ref) {
  return MapRepository(FirebaseFirestore.instance);
});

// Stream provider that automatically re-fetches hotspots when the active constituency changes
final constituencyHotspotsProvider = StreamProvider<List<HotspotModel>>((ref) {
  final constituency = ref.watch(constituencyProvider).constituency;
  if (constituency == null || constituency.isEmpty) {
    return Stream.value([]);
  }
  
  final repository = ref.watch(mapRepositoryProvider);
  return repository.streamHotspotsByConstituency(constituency);
});

class MapRepository {
  final FirebaseFirestore _firestore;

  MapRepository(this._firestore);

  // Stream all hotspots for a given constituency using proper indexing
  Stream<List<HotspotModel>> streamHotspotsByConstituency(String constituencyId) {
    return _firestore
        .collection('hotspots')
        .where('constituencyId', isEqualTo: constituencyId)
        .orderBy('priorityScore', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => HotspotModel.fromFirestore(doc))
            .toList());
  }

  // Future expansion: Adding filters for category, status, etc.
  Stream<List<HotspotModel>> streamFilteredHotspots({
    required String constituencyId,
    String? category,
    String? status,
  }) {
    Query query = _firestore.collection('hotspots').where('constituencyId', isEqualTo: constituencyId);
    
    if (category != null && category.isNotEmpty) {
      query = query.where('category', isEqualTo: category);
    }
    if (status != null && status.isNotEmpty) {
      query = query.where('status', isEqualTo: status);
    }
    
    return query.snapshots().map((snapshot) => snapshot.docs
        .map((doc) => HotspotModel.fromFirestore(doc as DocumentSnapshot<Map<String, dynamic>>))
        .toList());
  }
}
