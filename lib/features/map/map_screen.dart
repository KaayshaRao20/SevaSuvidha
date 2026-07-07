import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mp_portal/providers/constituency_provider.dart';
import 'package:mp_portal/models/hotspot_model.dart';
import 'package:mp_portal/features/map/map_repository.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  final MapController _mapController = MapController();
  HotspotModel? _selectedMarker;
  String _currentMapLayer = 'Normal Map';

  void _onMarkerTapped(HotspotModel marker) {
    setState(() {
      _selectedMarker = marker;
    });
    _mapController.move(marker.latLng, 15.0);
  }

  Widget _buildMapLayerDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _currentMapLayer,
          isDense: true,
          items: ['Normal Map', 'Satellite Map', 'Terrain Map'].map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
            );
          }).toList(),
          onChanged: (newValue) {
            if (newValue != null) {
              setState(() {
                _currentMapLayer = newValue;
              });
            }
          },
        ),
      ),
    );
  }

  String get _tileLayerUrl {
    if (_currentMapLayer == 'Satellite Map') {
      return 'https://cartodb-basemaps-{s}.global.ssl.fastly.net/dark_all/{z}/{x}/{y}.png'; 
    }
    if (_currentMapLayer == 'Terrain Map') {
      return 'https://basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}.png';
    }
    return 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
  }

  Widget _buildTopControls(String constituencyName) {
    return Positioned(
      top: 20,
      left: 20,
      right: 20,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search within $constituencyName...',
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
                onSubmitted: (value) {},
              ),
            ),
          ),
          const SizedBox(width: 16),
          _buildMapLayerDropdown(),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.layers, size: 20, color: Colors.black87),
                const SizedBox(width: 8),
                const Text('Overlays', style: TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMap(List<HotspotModel> markers, String constituencyName) {
    // If we have markers, use the first one's location as a rough center for now.
    // In a full production app, the constituency collection would provide a true bounding box.
    final initialCenter = markers.isNotEmpty ? markers.first.latLng : const LatLng(20.5937, 78.9629);

    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: initialCenter,
            initialZoom: markers.isNotEmpty ? 12 : 5,
            maxZoom: 18,
            minZoom: 5,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.all,
            ),
          ),
          children: [
            TileLayer(
              urlTemplate: _tileLayerUrl,
              userAgentPackageName: 'com.example.mp_portal',
            ),
            MarkerLayer(
              markers: markers.map((markerData) {
                final isSelected = _selectedMarker?.id == markerData.id;
                return Marker(
                  point: markerData.latLng,
                  width: isSelected ? 60 : 40,
                  height: isSelected ? 60 : 40,
                  child: GestureDetector(
                    onTap: () => _onMarkerTapped(markerData),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: markerData.priorityColor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: isSelected ? 3 : 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: markerData.priorityColor.withOpacity(0.5),
                            blurRadius: isSelected ? 12 : 6,
                            spreadRadius: isSelected ? 4 : 0,
                          ),
                        ],
                      ),
                      child: isSelected 
                          ? const Icon(Icons.adjust, color: Colors.white, size: 30)
                          : const SizedBox.shrink(),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
        _buildTopControls(constituencyName),
        Positioned(
          bottom: 20,
          left: 20,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.blue.withOpacity(0.5)),
            ),
            child: Row(
              children: [
                Container(width: 16, height: 16, color: Colors.blue.withOpacity(0.3)),
                const SizedBox(width: 8),
                Text('$constituencyName Boundary', style: const TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRightPanel() {
    final theme = Theme.of(context);
    
    if (_selectedMarker == null) {
      return Container(
        color: Colors.white,
        child: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.location_on, size: 48, color: Colors.grey),
              SizedBox(height: 16),
              Text('Select a location on the map', style: TextStyle(color: Colors.grey, fontSize: 16)),
            ],
          )
        ),
      );
    }

    final marker = _selectedMarker!;

    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.05),
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: marker.priorityColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: marker.priorityColor.withOpacity(0.3)),
                      ),
                      child: Text(
                        marker.priorityText,
                        style: TextStyle(
                          color: marker.priorityColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Text(
                      'Score: ${marker.priorityScore}/100',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: marker.priorityColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  marker.name,
                  style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.category, size: 16, color: Colors.grey.shade600),
                    const SizedBox(width: 4),
                    Text(
                      marker.category,
                      style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(width: 16),
                    Icon(Icons.people, size: 16, color: Colors.grey.shade600),
                    const SizedBox(width: 4),
                    Text(
                      '${marker.reports} Reports',
                      style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                _buildSectionTitle('AI Summary'),
                Text(marker.aiSummary, style: const TextStyle(height: 1.5)),
                const SizedBox(height: 24),
                
                _buildSectionTitle('Submission Breakdown'),
                _buildBreakdownChart(Map<String, int>.from(marker.breakdown), marker.reports),
                const SizedBox(height: 24),
                
                _buildSectionTitle('Infrastructure Gap'),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.orange.shade200),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.warning_amber_rounded, color: Colors.orange.shade800),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          marker.infrastructureGap,
                          style: TextStyle(color: Colors.orange.shade900),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                _buildSectionTitle('Population Impact'),
                Text(marker.populationImpact, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                const SizedBox(height: 24),

                _buildSectionTitle('Suggested Development Work'),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue.shade200),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.build_circle, color: Colors.blue.shade800),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          marker.suggestedWork,
                          style: TextStyle(color: Colors.blue.shade900),
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('View Complete Analysis', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildBreakdownChart(Map<String, int> breakdown, int total) {
    return Column(
      children: breakdown.entries.map((entry) {
        if (entry.value == 0) return const SizedBox.shrink();
        final percentage = total > 0 ? (entry.value / total) : 0.0;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              SizedBox(
                width: 100,
                child: Text(entry.key, style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
              ),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: percentage,
                    minHeight: 8,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade400),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 30,
                child: Text('${entry.value}', textAlign: TextAlign.right, style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final constituencyState = ref.watch(constituencyProvider);
    final constituencyName = constituencyState.constituency ?? 'Constituency';
    
    // Watch the real-time Firebase Stream
    final hotspotsAsync = ref.watch(constituencyHotspotsProvider);

    return Scaffold(
      body: Row(
        children: [
          Expanded(
            flex: 75,
            child: hotspotsAsync.when(
              data: (markers) => _buildMap(markers, constituencyName),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red, size: 48),
                    const SizedBox(height: 16),
                    Text('Failed to load GIS data: $err', style: const TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ),
          ),
          Container(
            width: 1,
            color: Colors.grey.shade300,
          ),
          Expanded(
            flex: 25,
            child: hotspotsAsync.isLoading 
                ? const Center(child: CircularProgressIndicator()) 
                : _buildRightPanel(),
          ),
        ],
      ),
    );
  }
}
