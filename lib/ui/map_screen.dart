import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../data/sample_heatmap_data.dart';
import '../models/heatmap_point.dart';

/// NOTE:
/// Markers are temporary visualization.
/// In production, these points are aggregated into
/// weighted heatmap tiles using QoE-derived intensity.


class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _loadMarkers();
  }

  void _loadMarkers() {
    for (final HeatmapPoint point in SampleHeatmapData.points) {
      _markers.add(
        Marker(
          markerId: MarkerId('${point.latitude},${point.longitude}'),
          position: LatLng(point.latitude, point.longitude),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            _qoeToHue(point.qoeScore),
          ),
          infoWindow: InfoWindow(title: _qoeLabel(point.qoeScore)),
        ),
      );
    }
  }

  double _qoeToHue(int qoe) {
    switch (qoe) {
      case 2:
        return BitmapDescriptor.hueGreen;
      case 1:
        return BitmapDescriptor.hueOrange;
      default:
        return BitmapDescriptor.hueRed;
    }
  }

  String _qoeLabel(int qoe) {
    switch (qoe) {
      case 2:
        return 'Good QoE';
      case 1:
        return 'Average QoE';
      default:
        return 'Poor QoE';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coverage Map')),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: LatLng(33.6844, 73.0479),
          zoom: 12,
        ),
        markers: _markers,
        zoomControlsEnabled: false,
        mapType: MapType.normal,
      ),
    );
  }
}
