import 'dart:async';
import 'dart:io';
import 'dart:math';

class NetworkTestResult {
  final double latencyMs;
  final double downloadMbps;
  final double uploadMbps;

  NetworkTestResult({
    required this.latencyMs,
    required this.downloadMbps,
    required this.uploadMbps,
  });
}

class NetworkTestService {
  /// Simple TCP ping (iOS-safe)
  Future<double> measureLatency() async {
    const host = 'speed.cloudflare.com';
    const port = 443;

    final stopwatch = Stopwatch()..start();
    try {
      final socket = await Socket.connect(
        host,
        port,
        timeout: const Duration(seconds: 2),
      );
      socket.destroy();
      stopwatch.stop();
      return stopwatch.elapsedMilliseconds.toDouble();
    } catch (_) {
      return 2000; // timeout fallback
    }
  }

  /// Download speed test (Ookla-style time-based)
  Future<double> measureDownload({int seconds = 6}) async {
    final url = Uri.parse('https://speed.cloudflare.com/__down?bytes=20000000');

    final client = HttpClient();
    int totalBytes = 0;
    final stopwatch = Stopwatch()..start();

    while (stopwatch.elapsed.inSeconds < seconds) {
      try {
        final request = await client.getUrl(url);
        final response = await request.close();

        await for (final chunk in response) {
          totalBytes += chunk.length;
          if (stopwatch.elapsed.inSeconds >= seconds) break;
        }
      } catch (_) {
        break;
      }
    }

    stopwatch.stop();
    final bits = totalBytes * 8;
    return bits / stopwatch.elapsedMilliseconds / 1000;
  }

  /// Upload speed test (simulated, iOS-safe)
  Future<double> measureUpload({int seconds = 6}) async {
    final random = Random();
    int totalBytes = 0;
    final stopwatch = Stopwatch()..start();

    while (stopwatch.elapsed.inSeconds < seconds) {
      final chunk = List<int>.generate(256 * 1024, (_) => random.nextInt(256));
      totalBytes += chunk.length;
      await Future.delayed(const Duration(milliseconds: 40));
    }

    stopwatch.stop();
    final bits = totalBytes * 8;
    return bits / stopwatch.elapsedMilliseconds / 1000;
  }

  /// Full active test (what Start Test calls)
  Future<NetworkTestResult> runFullTest() async {
    final latency = await measureLatency();
    final download = await measureDownload();
    final upload = await measureUpload();

    return NetworkTestResult(
      latencyMs: latency,
      downloadMbps: download,
      uploadMbps: upload,
    );
  }
}
