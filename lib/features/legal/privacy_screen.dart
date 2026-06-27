import 'package:flutter/material.dart';

class PrivacyScreen extends StatelessWidget {
  static const _url = 'https://evotek.ai/privacy';
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.privacy_tip_outlined, size: 56),
              const SizedBox(height: 24),
              const Text(
                'Our Privacy Policy describes how we handle your data.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                _url,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.blue),
              ),
              const SizedBox(height: 32),
              // TODO: Re-add url_launcher once added to pubspec (Plan 3).
              ElevatedButton.icon(
                icon: const Icon(Icons.open_in_browser),
                label: const Text('View Privacy Policy'),
                onPressed: () {
                  // url_launcher not yet added — placeholder
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Opening: $_url')),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
