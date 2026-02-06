import 'package:flutter/material.dart';
import '../services/network_test_service.dart';
import '../logic/qoe_scoring.dart';
import 'map_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _service = NetworkTestService();
  NetworkTestResult? _result;
  QoeResult? _qoe;
  bool _running = false;

  Future<void> _startTest() async {
    setState(() {
      _running = true;
      _result = null;
    });

    final result = await _service.runFullTest();

    final qoe = QoeScoring.evaluate(
      latencyMs: result.latencyMs,
      downloadMbps: result.downloadMbps,
      uploadMbps: result.uploadMbps,
    );

    setState(() {
      _result = result;
      _qoe = qoe;
      _running = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CrowdSignal')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Network Quality Measurement',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _running ? null : _startTest,
              child: Text(_running ? 'Measuring…' : 'Start Test'),
            ),

            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MapScreen()),
                );
              },
              child: const Text('Map / Heatmap'),
            ),

            const SizedBox(height: 20),

            if (_result != null) ...[
              _ResultTile(
                label: 'Latency',
                value: '${_result!.latencyMs.toStringAsFixed(0)} ms',
              ),
              _ResultTile(
                label: 'Download',
                value: '${_result!.downloadMbps.toStringAsFixed(1)} Mbps',
              ),
              _ResultTile(
                label: 'Upload',
                value: '${_result!.uploadMbps.toStringAsFixed(1)} Mbps',
              ),
            ],
            if (_qoe != null)
              Card(
                color: _qoe!.level == QoeLevel.good
                    ? Colors.green.shade700
                    : _qoe!.level == QoeLevel.average
                    ? Colors.orange.shade700
                    : Colors.red.shade700,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(
                    _qoe!.message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

            const Spacer(),

            const Text(
              'Passive measurements run automatically (iOS-optimized)',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultTile extends StatelessWidget {
  final String label;
  final String value;

  const _ResultTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 16)),
            Text(
              value,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
