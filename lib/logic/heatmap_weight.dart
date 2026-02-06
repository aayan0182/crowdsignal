class HeatmapWeight {
  static double fromQoe(int qoeScore) {
    switch (qoeScore) {
      case 2:
        return 1.0; // Good
      case 1:
        return 0.6; // Average
      default:
        return 0.3; // Poor
    }
  }
}
