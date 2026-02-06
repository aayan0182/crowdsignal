import 'package:flutter/material.dart';
import 'ui/home_screen.dart';
import 'ui/consent_screen.dart';
import 'services/preferences_service.dart';

class CrowdSignalApp extends StatelessWidget {
  const CrowdSignalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CrowdSignal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      home: const _ConsentGate(),
    );
  }
}

class _ConsentGate extends StatefulWidget {
  const _ConsentGate();

  @override
  State<_ConsentGate> createState() => _ConsentGateState();
}

class _ConsentGateState extends State<_ConsentGate> {
  bool? _passiveAllowed;
  bool _checkingConsent = true;

  @override
  void initState() {
    super.initState();
    _checkConsent();
  }

  Future<void> _checkConsent() async {
    final hasConsent = await PreferencesService.hasConsented();

    if (!hasConsent) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ConsentScreen()),
        );

        setState(() {
          _passiveAllowed = result ?? false;
          _checkingConsent = false;
        });
      });
    } else {
      final passive = await PreferencesService.passiveAllowed();
      setState(() {
        _passiveAllowed = passive;
        _checkingConsent = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_checkingConsent) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return const HomeScreen();
  }
}
