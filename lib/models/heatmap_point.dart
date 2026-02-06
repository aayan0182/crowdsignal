class HeatmapPoint {
  final double latitude;
  final double longitude;
  final int qoeScore; // 0 = poor, 1 = average, 2 = good
  final DateTime timestamp;

  HeatmapPoint({
    required this.latitude,
    required this.longitude,
    required this.qoeScore,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'lat': latitude,
      'lng': longitude,
      'qoe': qoeScore,
      'time': timestamp.millisecondsSinceEpoch,
    };
  }

  factory HeatmapPoint.fromMap(Map<String, dynamic> map) {
    return HeatmapPoint(
      latitude: map['lat'],
      longitude: map['lng'],
      qoeScore: map['qoe'],
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['time']),
    );
  }
}
