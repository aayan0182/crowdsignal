enum QoeLevel { good, average, poor }

class QoeResult {
  final QoeLevel level;
  final String message;

  QoeResult(this.level, this.message);
}

class QoeScoring {
  static QoeResult evaluate({
    required double latencyMs,
    required double downloadMbps,
    required double uploadMbps,
  }) {
    if (latencyMs < 60 && downloadMbps > 15 && uploadMbps > 5) {
      return QoeResult(QoeLevel.good, 'Excellent for video calls & streaming');
    }

    if (latencyMs < 120 && downloadMbps > 5) {
      return QoeResult(QoeLevel.average, 'Good for browsing & social media');
    }

    return QoeResult(QoeLevel.poor, 'Poor experience — network congested');
  }
}
