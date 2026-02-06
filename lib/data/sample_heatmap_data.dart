import '../models/heatmap_point.dart';

class SampleHeatmapData {
  static List<HeatmapPoint> points = [
    HeatmapPoint(
      latitude: 33.6844,
      longitude: 73.0479,
      qoeScore: 2, // good
      timestamp: DateTime.now(),
    ),
    HeatmapPoint(
      latitude: 33.6938,
      longitude: 73.0652,
      qoeScore: 1, // average
      timestamp: DateTime.now(),
    ),
    HeatmapPoint(
      latitude: 33.6700,
      longitude: 73.0300,
      qoeScore: 0, // poor
      timestamp: DateTime.now(),
    ),
  ];
}
