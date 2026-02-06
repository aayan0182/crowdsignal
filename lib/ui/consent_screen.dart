import 'package:flutter/material.dart';
import '../services/preferences_service.dart';

class ConsentScreen extends StatefulWidget {
  const ConsentScreen({super.key});

  @override
  State<ConsentScreen> createState() => _ConsentScreenState();
}

class _ConsentScreenState extends State<ConsentScreen> {
  bool _allowPassive = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Consent')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Before you continue',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            const Text(
              'CrowdSignal collects network performance data to evaluate mobile network quality.',
              style: TextStyle(fontSize: 15),
            ),

            const SizedBox(height: 12),

            const Text(
              'What we collect:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text('• Network speed and latency'),
            const Text('• Network operator and technology'),
            const Text('• Approximate location for coverage mapping'),

            const SizedBox(height: 12),

            const Text(
              'What we do NOT collect:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text('• Personal identity'),
            const Text('• Messages, calls, or media'),
            const Text('• Audio or background content'),

            const SizedBox(height: 20),

            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Allow passive measurements'),
              subtitle: const Text(
                'Passive measurements run occasionally in the background '
                'to improve coverage accuracy (iOS-optimized).',
              ),
              value: _allowPassive,
              onChanged: (value) {
                setState(() {
                  _allowPassive = value;
                });
              },
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await PreferencesService.saveConsent(_allowPassive);
                  Navigator.pop(context, _allowPassive);
                },
                child: const Text('I Agree'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
